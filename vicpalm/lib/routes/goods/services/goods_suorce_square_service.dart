import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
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

  /// 获取货源广场数据
  /// wzj 2021/9/29 11:34
  ///
  /// 参数：
  ///
  /// * [keyword] 类型: [String], 必填 关键词
  /// * [statuses] 类型: [jsonStr], 必填 状态
  /// * [pageIndex] - 类型: [String] - 选填 默认值为1, 第几页
  /// * [pageLimit] 类型: [String], 选填 默认值为10, 每页多少条
  /// * [hidden] - 类型: [String] - 选填 隐藏标识,传-1则公开和私密一起返回
  /// * [excludedTypeCodes] 类型: [String], 选填 排除货源类型码
  /// * [tagCodes] - 类型: [jsonStr] - 选填 行业分类
  /// * [sortType] 类型: [String], 选填 排序(distance:距离; time:时间; hot:热度)
  /// * [sortOrder] - 类型: [String] - 选填 顺序(desc:降序; asc:升序)
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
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
    // 没有关键字时loading 关键字搜索时静默
    final _result = await HttpControl().get<GoodsSourceSquareData>(
        GoodsApi.goodsSpecList,
        data: map,
        loading: map['keyword'] == '' ? true : false);
    return _result ?? GoodsSourceSquareData();
  }

  /// 从商品池获取货源商品
  Future<GoodsSourceEntity?> getProductInfoFromCache(String productCode) async {
    return goodsSourceMap[productCode];
  }

  ///获取货源详情
  /// wzj 2021/9/29 11:34
  ///
  /// 参数：
  ///
  /// * [productCode] 类型: [String], 必填  商品编号
  ///
  /// 结果：
  ///
  /// * [GoodsSourceEntity] - 如果为null则返回空的实体
  ///
  Future<GoodsSourceEntity> getProductInfo(String productCode) async {
    GoodsSourceEntity _goodsSourceEntity = GoodsSourceEntity();
    try {
      final _result = await ApiClient().getResult<GoodsSourceEntity>(
          path: GoodsApi.productInfo,
          query: <String, String>{'productCode': productCode});
      if (_result.data != null) {
        _goodsSourceEntity = _result.data!;
        goodsSourceMap[productCode] = _goodsSourceEntity;
        cacheGoodsSource();
      }
    } catch (e) {
      Logger().debug(e);
    }
    return _goodsSourceEntity;
  }

  ///获取货源销售情况
  /// wzj 2021/9/29 11:34
  ///
  /// 参数：
  ///
  /// * [productCode] 类型: [String], 必填  商品编号
  ///
  /// 结果：
  ///
  /// * [ParamsEntity] - 如果为null则返回空的实体
  ///
  Future<ParamsEntity> getParams(String productCode) async {
    try {
      final _result = await ApiClient().getResult<ParamsEntity>(
          path: GoodsApi.params,
          query: <String, String>{'productCode': productCode});
      if (_result.result) {
        return _result.data ?? ParamsEntity();
      }
    } catch (e) {
      Logger().debug(
        'getParams',
      );
    }
    return ParamsEntity();
  }

  ///单货源代理
  /// wzj 2021/9/29 11:34
  ///
  /// 参数：
  ///
  /// * [productCode] 类型: [String], 必填  商品编号
  ///
  /// 结果：
  ///
  /// * [bool] - 是否申请成功
  ///
  Future<bool> agentSupply(String productCode) async {
    String agentCode = '';
    if (_userController.userInfo.merchantCode != null) {
      agentCode = _userController.userInfo.merchantCode!;
    }
    //判断公共事务  判断是否公共事务的方法
    // merchantType=='official' || (merchantType = ='merchant' && official == 1)
    if (_userController.userInfo.merchantType == 'official' ||
        (_userController.userInfo.merchantType == 'merchant' &&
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
    var data = <String, dynamic>{
      'agentCode': agentCode,
      'productCode': productCode
    };
    final _result =
        await HttpControl().post<ResultInfo>(GoodsApi.agentSupply, data: data);
    return _result?.result ?? false;
  }

  ///整店代理
  /// wzj 2021/9/29 11:34
  ///
  /// 参数：
  ///
  /// * [storeCode] 类型: [String], 必填  目标商家code
  ///
  /// 结果：
  ///
  /// * [bool] - 是否申请成功
  ///
  Future<ApiClientResult<List<dynamic>>?> agentTheShop(String storeCode) async {
    //判断公共事务  判断是否公共事务的方法
    if (_userController.userInfo.merchantType == 'official' ||
        (_userController.userInfo.merchantType == 'merchat' &&
            _userController.userInfo.official == 1)) {
      DSToast.show(text: '当前角色不适用');
      return const ApiClientResult();
    }
    //判断企业状态是否过期
    final merchantStatus = _userController.userInfo.status;
    if (merchantStatus != 1) {
      if (merchantStatus == 3) {
        DSToast.show(text: '您的企业已过期');
        return const ApiClientResult();
      } else {
        DSToast.show(text: '您还未入驻企业或品牌厂家');
        return const ApiClientResult();
      }
    }
    try {
      final _result = await ApiClient().postResult<List<dynamic>>(
          path: GoodsApi.agentTheShop,
          query: <String, String>{'storeCode': storeCode},
          showLoading: true);
      if (_result.data != null) {
        return _result;
      }
    } catch (e) {
      Logger().debug(e.toString());
    }
    return const ApiClientResult();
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
