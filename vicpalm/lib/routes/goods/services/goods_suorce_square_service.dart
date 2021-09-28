import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_square_repository_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/params_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

///货源广场数据层
mixin GoodsSourceSquareService {
  /// 货源商品池
  final goodsSourceMap = <String, GoodsSourceEntity>{};

  ///用户控制器
  final _userController = Get.find<UserController>();

  // final _goodsSourceSquareRepository = GoodsSourceSquareRepository();

  ///获取货源广场数据
  /// 参数statuses,tagCodes需传json
  Future<GoodsSourceSquareData> getGoodsSpecList({
    String? pageIndex = '1',
    String? pageLimit = '10',
    String? hidden,
    String? excludedTypeCodes,
    String? tagCodes,
    String? sortType,
    String? sortOrder,
    required String keyword,
    required String statuses,
  }) async {
    // late GoodsSourceSquareData _goodSourceSquare;
    // //判读分店则传总店商家code  仅显示总店的货源
    // if (_userController.merchantInfo.merchantType == 'branchStore') {
    //   try {
    //     late ApiClientResult<GoodsSourceSquareData> _result;
    //     if (tagCodes != '' && keyword != '') {
    //       _result = await _goodsSourceSquareRepository.getGoodsSpecList(
    //         pageIndex: pageIndex,
    //         pageLimit: pageLimit,
    //         statuses: statuses,
    //         hidden: hidden,
    //         excludedTypeCodes: excludedTypeCodes,
    //         sortType: sortType,
    //         sortOrder: sortOrder,
    //         keyword: keyword,
    //         tagCodes: tagCodes,
    //         storeCode: _userController.userInfo.mainStoreCode,
    //       );
    //     } else if (keyword != '') {
    //       _result = await _goodsSourceSquareRepository.getGoodsSpecList(
    //         pageIndex: pageIndex,
    //         pageLimit: pageLimit,
    //         statuses: statuses,
    //         hidden: hidden,
    //         excludedTypeCodes: excludedTypeCodes,
    //         sortType: sortType,
    //         sortOrder: sortOrder,
    //         keyword: keyword,
    //         storeCode: _userController.userInfo.mainStoreCode,
    //       );
    //     } else if (tagCodes != '') {
    //       _result = await _goodsSourceSquareRepository.getGoodsSpecList(
    //         pageIndex: pageIndex,
    //         pageLimit: pageLimit,
    //         statuses: statuses,
    //         hidden: hidden,
    //         excludedTypeCodes: excludedTypeCodes,
    //         sortType: sortType,
    //         sortOrder: sortOrder,
    //         tagCodes: tagCodes,
    //         storeCode: _userController.userInfo.mainStoreCode,
    //       );
    //     } else {
    //       _result = await _goodsSourceSquareRepository.getGoodsSpecList(
    //         pageIndex: pageIndex,
    //         pageLimit: pageLimit,
    //         statuses: statuses,
    //         hidden: hidden,
    //         excludedTypeCodes: excludedTypeCodes,
    //         sortType: sortType,
    //         sortOrder: sortOrder,
    //         storeCode: _userController.userInfo.mainStoreCode,
    //       );
    //     }
    //     if (_result.result && _result.data != null) {
    //       _goodSourceSquare = _result.data!;
    //     } else {
    //       _goodSourceSquare = GoodsSourceSquareData();
    //     }
    //   } catch (e) {
    //     e.printError();
    //   }
    // } else {
    //   try {
    //     late ApiClientResult<GoodsSourceSquareData> _result;
    //     if (tagCodes != '' && keyword != '') {
    //       _result = await _goodsSourceSquareRepository.getGoodsSpecList(
    //         pageIndex: pageIndex,
    //         pageLimit: pageLimit,
    //         statuses: statuses,
    //         hidden: hidden,
    //         excludedTypeCodes: excludedTypeCodes,
    //         sortType: sortType,
    //         sortOrder: sortOrder,
    //         keyword: keyword,
    //         tagCodes: tagCodes,
    //       );
    //     } else if (keyword != '') {
    //       _result = await _goodsSourceSquareRepository.getGoodsSpecList(
    //         pageIndex: pageIndex,
    //         pageLimit: pageLimit,
    //         statuses: statuses,
    //         hidden: hidden,
    //         excludedTypeCodes: excludedTypeCodes,
    //         sortType: sortType,
    //         sortOrder: sortOrder,
    //         keyword: keyword,
    //       );
    //     } else if (tagCodes != '') {
    //       _result = await _goodsSourceSquareRepository.getGoodsSpecList(
    //         pageIndex: pageIndex,
    //         pageLimit: pageLimit,
    //         statuses: statuses,
    //         hidden: hidden,
    //         excludedTypeCodes: excludedTypeCodes,
    //         sortType: sortType,
    //         sortOrder: sortOrder,
    //         tagCodes: tagCodes,
    //       );
    //     } else {
    //       _result = await _goodsSourceSquareRepository.getGoodsSpecList(
    //         pageIndex: pageIndex,
    //         pageLimit: pageLimit,
    //         statuses: statuses,
    //         hidden: hidden,
    //         excludedTypeCodes: excludedTypeCodes,
    //         sortType: sortType,
    //         sortOrder: sortOrder,
    //       );
    //     }
    //     if (_result.result && _result.data != null) {
    //       _goodSourceSquare = _result.data!;
    //     } else {
    //       _goodSourceSquare = GoodsSourceSquareData();
    //     }
    //   } catch (e) {
    //     e.printError();
    //   }
    // }
    //
    // return _goodSourceSquare;

    var map = <String, dynamic>{};
    //判读分店则传总店商家code  仅显示总店的货源
    if (_userController.merchantInfo.merchantType != 'branchStore') {
      map = <String, dynamic>{
        'pageIndex': pageIndex,
        'pageLimit': pageLimit,
        'statuses': statuses,
        'hidden': hidden,
        'excludedTypeCodes': excludedTypeCodes,
        'sortType': sortType,
        'sortOrder': sortOrder,
        'keyword': keyword,
        'tagCodes': tagCodes,
      };
    } else {
      map.addAll(<String, dynamic>{
        'storeCode': _userController.userInfo.mainStoreCode,
      });
    }
    // 去除空值
    map.removeWhere((key, dynamic value) => value == null);
    final _result = await HttpControl()
        .get<GoodsSourceSquareData>(GoodsApi.goodsSpecList, data: map);
    return _result ?? GoodsSourceSquareData();
  }

  /// 从商品池获取货源商品
  Future<GoodsSourceEntity?> getProductInfoFromCache(String productCode) async {
    return goodsSourceMap[productCode];
  }

  ///获取货源详情
  Future<GoodsSourceEntity?> getProductInfo(String productCode) async {
    GoodsSourceEntity? _goodsSourceEntity;
    try {
      // final _result =
      //     await _goodsSourceSquareRepository.getProductInfo(productCode);
      final _result = await HttpControl().get<GoodsSourceEntity>(
          GoodsApi.productInfo,
          data: {'productCode': productCode});
      if (_result != null) {
        _goodsSourceEntity = _result;
        goodsSourceMap[productCode] = _goodsSourceEntity;
        cacheGoodsSource();
      }
    } catch (e) {
      Logger().debug(e);
    }
    return _goodsSourceEntity;
  }

  ///获取货源销售情况
  Future<ParamsEntity> getParams(String productCode) async {
    // late ParamsEntity _paramsEntity;
    // try {
    //   final _result = await _goodsSourceSquareRepository.getParams(productCode);
    //   if (_result.result && _result.data != null) {
    //     _paramsEntity = _result.data!;
    //   } else {
    //     _paramsEntity = ParamsEntity();
    //   }
    // } catch (e) {
    //   Logger().debug(e);
    // }
    // return _paramsEntity;
    final _result = await HttpControl()
        .get<ParamsEntity>(GoodsApi.params, data: {'productCode': productCode});
    return _result ?? ParamsEntity();
  }

  ///单货源代理
  Future<bool> agentSupply(String productCode) async {
    String agentCode = '';
    if (_userController.userInfo.merchantCode != null) {
      agentCode = _userController.userInfo.merchantCode!;
    }
    //判断公共事务  判断是否公共事务的方法
    // merchantType=='official' || (merchantType = ='merchat' && official == 1)
    if (_userController.userInfo.merchantType == 'official' ||
        (_userController.userInfo.merchantType == 'merchat' &&
            _userController.userInfo.official == 1)) {
      DSToast.show(text: '当前角色不适用');
      return false;
    }
    //判断企业状态是否过期
    final merchantStatus = _userController.userInfo.status;
    if (merchantStatus != 1) {
      if (merchantStatus == 3) {
        DSToast.show(text: '您的企业已过期');
        return false;
      } else {
        DSToast.show(text: '您还未入驻企业或品牌厂家');
        return false;
      }
    }

    // late ApiClientResult<dynamic> _result;
    // try {
    //   _result = await _goodsSourceSquareRepository.agentSupply(
    //       agentCode, productCode);
    //   if (_result.result == false) {
    //     DSToast.show(text: _result.message);
    //   }
    // } catch (e) {
    //   e.printError();
    //   return false;
    // }
    // return _result.result;

    var data = <String, dynamic>{
      'agentCode': agentCode,
      'productCode': productCode
    };
    final _result =
        await HttpControl().post<ResultInfo>(GoodsApi.agentSupply, data: data);
    return _result?.result ?? false;
  }

  ///整店代理
  Future<bool> agentTheShop(String storeCode) async {
    //判断公共事务  判断是否公共事务的方法
    if (_userController.userInfo.merchantType == 'official' ||
        (_userController.userInfo.merchantType == 'merchat' &&
            _userController.userInfo.official == 1)) {
      DSToast.show(text: '当前角色不适用');
      return false;
    }
    //判断企业状态是否过期
    final merchantStatus = _userController.userInfo.status;
    if (merchantStatus != 1) {
      if (merchantStatus == 3) {
        DSToast.show(text: '您的企业已过期');
        return false;
      } else {
        DSToast.show(text: '您还未入驻企业或品牌厂家');
        return false;
      }
    }
    // late ApiClientResult<dynamic> _result;
    // try {
    //   _result = await _goodsSourceSquareRepository.agentTheShop(storeCode);
    //   if (_result.result == false) {
    //     DSToast.show(text: _result.message);
    //   }
    // } catch (e) {
    //   e.printError();
    // }
    // return _result.result;

    final _result = await HttpControl().post<ResultInfo>(GoodsApi.agentTheShop,
        data: {'storeCode': storeCode});
    return _result?.result ?? false;
  }

  /// 缓存货源商品
  bool cacheGoodsSource() {
    try {
      final Map<String, String> save = {};
      for (final String key in goodsSourceMap.keys) {
        final GoodsSourceEntity info = goodsSourceMap[key]!;
        final temp = info.toJson();
        final String str = json.encode(temp);
        save[key] = str;
      }
      final String jsonStr = json.encode(save);
      return MMKVStorage().setString(
        GoodsCacheKeys.goodsSourceCacheKey,
        jsonStr,
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'cacheGoodsSource',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  /// 读取缓存货源商品
  bool getCacheGoodsSource() {
    try {
      final jsonString =
          MMKVStorage().getString(GoodsCacheKeys.goodsSourceCacheKey);

      if (jsonString == null) {
        return false;
      }

      final Map<String, String> temp =
          Map<String, String>.from(json.decode(jsonString) as Map);
      for (final String key in temp.keys) {
        final Map map = json.decode(temp[key]!) as Map;
        goodsSourceMap[key] =
            GoodsSourceEntity().fromJson(Map<String, dynamic>.from(map));
      }
      return true;
    } catch (error, stackTrace) {
      Logger().debug(
        'getCacheGoodsSource',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  /// 清除缓存
  bool clearCacheGoodsSource() {
    try {
      return MMKVStorage().setString(GoodsCacheKeys.goodsSourceCacheKey, "");
    } catch (error, stackTrace) {
      Logger().debug(
        'clearCacheGoodsSource',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }
  }
}
