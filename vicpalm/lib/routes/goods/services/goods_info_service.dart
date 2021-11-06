import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_spec_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_coupons_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_info.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/repositories/goods_info_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 数据层服务
mixin GoodsInfoService {
  final _userController = Get.find<UserController>();

  final _goodsInfoRepository = GoodsInfoRepository();

  final _goodsInfoMap = <String, GoodsInfo>{}.obs;

  /// 获取商品池
  Map<String, GoodsInfo> get goodsInfoMap => _goodsInfoMap;

  /// 添加商品池监听
  void addGoodsInfoMapListener(Function callBack) {
    _goodsInfoMap.listen((Map<String, GoodsInfo> temp) {
      callBack();
    });

    _goodsInfoMap.addListener(GetStream(onListen: () {
      callBack();
    }));
  }

  /// 根据 eventCode 获取商品信息
  GoodsInfo? getGoodsInfoByEventCode(String eventCode) {
    _goodsInfoMap.assignAll(getCachedGoodsInfo());
    final GoodsInfo? _result = _goodsInfoMap[eventCode];
    if (_result != null) {
      return _result;
    }
    return null;
  }

  /// 空
  Future<List<GetGoodsSpecListResponseData>> _getGoodsSpecList() async =>
      <GetGoodsSpecListResponseData>[];

  /// 空
  Future<int> _getUserStatusOfMerchant() async => 0;

  /// 获取商品信息
  Future<ApiClientResult<GoodsInfo>> getGoodsInfoFromRemote(
      String eventCode) async {
    final _resultData = GoodsInfo();
    ApiClientResult<GoodsInfo> _result = const ApiClientResult<GoodsInfo>();

    bool success = false;

    try {
      // 获取商品信息
      final _goodsInfoResult = await ApiClient()
          .getResult<GetGoodsInfoResponseData>(
              path: GoodsApi.goodsInfo,
              query: <String, String>{"eventCode": eventCode});
      // await _goodsInfoRepository.getGoodsInfo(eventCode);
      success = _goodsInfoResult.success;

      if (_goodsInfoResult.isDataValid && _goodsInfoResult.data!.id != null) {
        final _goodsInfo = _goodsInfoResult.data!;
        final _userId = _userController.userInfo.id;
        final _merchantCode = _goodsInfo.merchant?.code;
        final _productCode = _goodsInfo.productCode;

        _resultData.goodsInfo = _goodsInfo;

        /*
        final _syncResult = await Future.wait([
          if (_productCode != null)
            // _goodsInfoRepository.getGoodsSpecList(_productCode)
            ApiClient().getResult<List<GetGoodsSpecListResponseData>>(
                path: GoodsApi.goodsSkuList,
                query: <String, String>{"productCode": _productCode})
          else
            _getGoodsSpecList(),
          if (_merchantCode != null && _userId != null)
            // _goodsInfoRepository.getUserStatusOfMerchant(_merchantCode, _userId)
            ApiClient().getResult<int>(
                path: GoodsApi.userStatusOfMerchant,
                query: <String, String>{
                  "merchantCode": _merchantCode,
                  "userId": _userId
                })
          else
            _getUserStatusOfMerchant(),
        ]);

         */

        final _goodsSpecListResult = await ApiClient()
            .getResult<List<GetGoodsSpecListResponseData>>(
                path: GoodsApi.goodsSkuList,
                query: <String, String>{"productCode": _productCode!});

        // final _goodsSpecListResult = _syncResult[0];
        if (_goodsSpecListResult.isDataValid) {
          _resultData.goodsSpecList = _goodsSpecListResult.data;
          // _goodsSpecListResult.data as List<GetGoodsSpecListResponseData>?;
        }

        // final _userStatusOfMerchant = _syncResult[1];
        final _userStatusOfMerchant = await ApiClient().getResult<int>(
            path: GoodsApi.userStatusOfMerchant,
            query: <String, String>{
              "merchantCode": _merchantCode ?? "",
              "userId": _userId ?? ""
            });
        if (_userStatusOfMerchant.isDataValid) {
          _resultData.userStatusOfMerchant =
              _userStatusOfMerchant.data; // as int?;
        }

        success = _goodsSpecListResult.isDataValid &&
            _userStatusOfMerchant.isDataValid;
        _result = _result.copyWith(result: success, data: _resultData);

        final Map<String, Map<String, dynamic>> specList =
            <String, Map<String, dynamic>>{};
        List images = <dynamic>[];
        if (_resultData.goodsInfo?.fileJson != null) {
          final Map map =
              json.decode(_resultData.goodsInfo?.fileJson ?? "") as Map;
          images = map["illustration"] == null
              ? <dynamic>[]
              : map["illustration"] as List;
        }
        final String image = images.isNotEmpty ? images[0].toString() : "";

        for (final GetGoodsInfoResponseDataProductSkus productSkus
            in _resultData.goodsInfo?.product?.skus ?? []) {
          for (final GetGoodsInfoResponseDataOnshelfOnshelfSkus onShelfSkus
              in _resultData.goodsInfo?.onshelf?.onshelfSkus ?? []) {
            if (productSkus.properties == onShelfSkus.properties) {
              final Map<String, dynamic> sku = <String, dynamic>{};
              sku["stock"] = productSkus.stock;
              sku["weight"] = productSkus.weight;
              sku["damagePrice"] = productSkus.damagePrice;
              sku["suggestedPriceYuan"] = productSkus.suggestedPriceYuan;
              sku["price"] = onShelfSkus.price;
              sku["onshelfCode"] = onShelfSkus.onshelfCode;
              sku["url"] =
                  (onShelfSkus.url ?? "").isEmpty ? image : onShelfSkus.url;
              sku["properties"] = productSkus.properties;
              specList[productSkus.properties!] = sku;
              break;
            }
          }
        }

        if (_resultData.goodsInfo?.typeCode == "universalRebate" &&
            _resultData.goodsInfo?.rebateEventProducts != null) {
          for (final GetGoodsInfoResponseDataRebateEventProducts products
              in _resultData.goodsInfo!.rebateEventProducts!) {
            Map<String, dynamic> sku = <String, dynamic>{};
            sku = specList[products.skuProperties]!;
            sku["discountPrice"] = products.discountPrice;
            sku["bonus"] = products.bonus;
            sku["referencePrice"] = products.referencePrice;
            specList[products.skuProperties!] = sku;
          }
        }
        // else if (_resultData.goodsInfo?.typeCode == "inreward" &&
        //     _resultData.goodsInfo?.inRewardEventProduct != null) {
        //   for (final Map item
        //       in _resultData.goodsInfo?.inRewardEventProduct ?? []) {
        //     Map<String, dynamic> sku = <String, dynamic>{};
        //     sku = specList[item["skuProperties"]]!;
        //     sku["discountPrice"] = item["discountPrice"];
        //     sku["bonus"] = item["bonus"];
        //     sku["managerBonus"] = item["managerBonus"];
        //     sku["referencePrice"] = item["referencePrice"];
        //     specList[item["skuProperties"].toString()] = sku;
        //   }
        // } else if (_resultData.goodsInfo?.typeCode == "original" &&
        //     _resultData.goodsInfo?.originalEventProducts != null) {
        //   for (final Map item
        //       in _resultData.goodsInfo?.originalEventProducts ?? []) {
        //     Map<String, dynamic> sku = <String, dynamic>{};
        //     sku = specList[item["skuProperties"]]!;
        //     sku["discountPrice"] = item["discountPrice"];
        //     sku["referencePrice"] = item["referencePrice"];
        //     specList[item["skuProperties"].toString()] = sku;
        //   }
        // }

        _resultData.goodsSpecMap = specList;

        // 更新
        _goodsInfoMap.assign(eventCode, _resultData);

        // 缓存
        // cacheGoodsInfo(_resultData);
        cacheGoodsInfoMap();

        _goodsInfoRepository.addStoreBrowRecord(
            _resultData.goodsInfo!.title!, _resultData.goodsInfo!.code!);
      } else {
        _result.copyWith(
          result: false,
          resultCode: _goodsInfoResult.resultCode,
          message: _goodsInfoResult.message,
        );
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getGoodsInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _result;
  }

  /// 获取缓存的商品信息
  Map<String, GoodsInfo> getCachedGoodsInfo() {
    Map<String, dynamic> result = <String, dynamic>{};
    try {
      // 从缓存获取
      final jsonString =
          MMKVStorage().getString(GoodsCacheKeys.goodsInfoCacheKey);
      // 序列化
      if (jsonString != null) {
        result = json.decode(jsonString) as Map<String, dynamic>;

        for (final String key in result.keys) {
          final map =
              json.decode(result[key].toString()) as Map<String, dynamic>;
          final GoodsInfo temp = GoodsInfo.fromJson(map);
          _goodsInfoMap.assign(key, temp);
        }
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCachedGoodsInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _goodsInfoMap;
  }

  /// 缓存商品池
  bool cacheGoodsInfoMap() {
    try {
      final Map<String, String> save = {};
      for (final String key in _goodsInfoMap.keys) {
        final GoodsInfo info = _goodsInfoMap[key]!;
        final String str = json
            .encode(info.toJson()); //json.encode(_goodsInfoMap[key]!.toJson());
        save[key] = str;
      }
      final String jsonStr = json.encode(save);
      return MMKVStorage().setString(
        GoodsCacheKeys.goodsInfoCacheKey,
        jsonStr,
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'cacheGoodsInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取缓存商品池
  bool getCacheGoodsInfoMap() {
    try {
      // 从缓存获取
      final jsonString =
          MMKVStorage().getString(GoodsCacheKeys.goodsInfoCacheKey);
      // 序列化
      if (jsonString != null) {
        final Map<String, dynamic> temp =
            json.decode(jsonString) as Map<String, dynamic>;

        temp.keys.map((String key) {
          final GoodsInfo goods = GoodsInfo.fromJson(
            temp[key] as Map<String, dynamic>,
          );
          _goodsInfoMap[key] = goods;
        });
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCachedGoodsInfo',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }

    return true;
  }

  /// 缓存商品信息
  bool cacheGoodsInfo(GoodsInfo result) {
    try {
      return MMKVStorage().setString(
        GoodsCacheKeys.goodsInfoCacheKey,
        json.encode(result.toJson()),
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'cacheGoodsInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 清除缓存的商品信息
  bool clearCachedGoodsInfo() {
    try {
      MMKVStorage().removeValue(GoodsCacheKeys.goodsInfoCacheKey);
      return true;
    } catch (error, stackTrace) {
      Logger().debug(
        'clearCachedGoodsInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取物流模板
  Future<Map<String, dynamic>> getProLogisticsInfo(
      String productCode, String provinceCodes) async {
    Map<String, dynamic> result = <String, dynamic>{};
    try {
      final data = await _goodsInfoRepository.getProLogisticsInfo(
          productCode, provinceCodes);
      result = data.data ?? <String, dynamic>{};
    } catch (error, stackTrace) {
      Logger().debug(
        'getProLogisticsInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return result;
  }

  /// 获取商品规格
  Future<List<GetGoodsSpecListResponseData>> getGoodsSpecList(
      String productCode) async {
    List<GetGoodsSpecListResponseData> res = [];
    try {
      final temp = await _goodsInfoRepository.getGoodsSpecList(productCode);
      if (temp.isDataValid) {
        res = temp.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getGoodsSpecList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return res;
  }

  /// 获取商品优惠券
  Future<List<GoodsCouponsEntity>> getGoodsCouponList(
      String onshelfCode, String skuProperties) async {
    List<GoodsCouponsEntity> res = [];
    try {
      final temp =
          await _goodsInfoRepository.getCouponList(onshelfCode, skuProperties);
      if (temp.isDataValid) {
        res = temp.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getGoodsCouponList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return res;
  }

  /// 分享后提交已分享
  Future<bool> submitSharedService(
      {required String eventCode, required String typeCode}) async {
    var result = false;
    try {
      final temp = await ApiClient().postResult<String>(
          path: typeCode == "internal"
              ? GoodsApi.submitSharedInternalRewardEvent
              : typeCode == "original"
                  ? GoodsApi.submitSharedOriginalEvent
                  : GoodsApi.submitSharedRewardEvent,
          query: <String, String>{"eventCode": eventCode});
      if (temp.result && temp.data != null) {
        result = true;
      }
    } catch (e, s) {
      Logger().debug(
        'submitSharedService',
        error: e,
        stackTrace: s,
      );
    }
    return result;
  }
}
