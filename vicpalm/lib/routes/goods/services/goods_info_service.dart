import 'dart:convert';

import 'package:weclubbing_storage/weclubbing_storage.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';

import 'package:com_weclubbing_vicpalm/routes/goods/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_spec_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_info.dart';

import 'package:com_weclubbing_vicpalm/routes/goods/repositories/goods_info_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 数据层服务
mixin GoodsInfoService {
  final _userController = Get.find<UserController>();

  final _goodsInfoRepository = GoodsInfoRepository();

  final _goodsInfoMap = <String, GoodsInfo>{}.obs;

  /// 获取商品池
  Map<String,GoodsInfo> get goodsInfoMap => _goodsInfoMap;

  /// 根据 eventCode 获取商品信息
  GoodsInfo? getGoodsInfoByEventCode(String eventCode) {
    GoodsInfo? _result = _goodsInfoMap[eventCode];
    if (_result != null) {
      return _result;
    }
    if ((_result = getCachedGoodsInfo()) != null) {
      _goodsInfoMap.assign(eventCode, _result!);
      return _result;
    }
    return null;
  }

  /// 空
  Future<ApiClientResult<List<GetGoodsSpecListResponseData>>>
      _getGoodsSpecList() async =>
          const ApiClientResult<List<GetGoodsSpecListResponseData>>();

  /// 空
  Future<ApiClientResult<int>> _getUserStatusOfMerchant() async =>
      const ApiClientResult<int>();

  /// 获取商品信息
  Future<ApiClientResult<GoodsInfo>> getGoodsInfoFromRemote(
      String eventCode) async {
    final _resultData = GoodsInfo();
    ApiClientResult<GoodsInfo> _result = const ApiClientResult<GoodsInfo>();

    bool success = false;

    try {
      // 获取商品信息
      final _goodsInfoResult =
          await _goodsInfoRepository.getGoodsInfo(eventCode);
      success = _goodsInfoResult.success;

      if (_goodsInfoResult.isDataValid && _goodsInfoResult.data!.id != null) {
        final _goodsInfo = _goodsInfoResult.data!;
        final _userId = _userController.userInfo.id;
        final _merchantCode = _goodsInfo.merchant?.code;
        final _productCode = _goodsInfo.productCode;

        _resultData.goodsInfo = _goodsInfo;

        final _syncResult = await Future.wait([
          if (_productCode != null)
            _goodsInfoRepository.getGoodsSpecList(_productCode)
          else
            _getGoodsSpecList(),
          if (_merchantCode != null && _userId != null)
            _goodsInfoRepository.getUserStatusOfMerchant(_merchantCode, _userId)
          else
            _getUserStatusOfMerchant(),
        ]);

        final _goodsSpecListResult = _syncResult[0];
        if (_goodsSpecListResult.isDataValid) {
          _resultData.goodsSpecList =
              _goodsSpecListResult.data as List<GetGoodsSpecListResponseData>?;
        }

        final _userStatusOfMerchant = _syncResult[1];
        if (_userStatusOfMerchant.isDataValid) {
          _resultData.userStatusOfMerchant = _userStatusOfMerchant.data as int?;
        }

        success = _goodsSpecListResult.isDataValid &&
            _userStatusOfMerchant.isDataValid;
        _result = _result.copyWith(result: success, data: _resultData);

        // 更新
        _goodsInfoMap.assign(eventCode, _resultData);

        // 缓存
        // cacheGoodsInfo(_resultData);
        cacheGoodsInfoMap();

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
  GoodsInfo? getCachedGoodsInfo() {
    GoodsInfo? _result;
    try {
      // 从缓存获取
      final jsonString =
          MMKVStorage().getString(GoodsCacheKeys.goodsInfoCacheKey);
      // 序列化
      if (jsonString != null) {
        _result = GoodsInfo.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
      if (_result != null &&
          _result.goodsInfo != null &&
          _result.goodsInfo!.code != null) {
        _goodsInfoMap.assign(_result.goodsInfo!.code!, _result);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCachedGoodsInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _result;
  }

  /// 缓存商品池
  bool cacheGoodsInfoMap(){
    try {
      return MMKVStorage().setString(
        GoodsCacheKeys.goodsInfoCacheKey,
        json.encode(_goodsInfoMap.toJson()),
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
  bool getCacheGoodsInfoMap(){

    try {
      // 从缓存获取
      final jsonString =
      MMKVStorage().getString(GoodsCacheKeys.goodsInfoCacheKey);
      // 序列化
      if (jsonString != null) {

        final Map<String, dynamic> temp = json.decode(jsonString) as Map<String,dynamic>;

        temp.keys.map((String key){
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
}
