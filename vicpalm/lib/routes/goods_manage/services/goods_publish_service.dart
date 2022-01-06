import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/spec_list_item_entity.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 商品发布/编辑数据层服务
mixin GoodsPublishService {
  /// 获取规格清单
  /// * 参数
  /// 返回值 List<SpecListItemEntity>
  Future<List<SpecListItemEntity>?> specListReq() async {
    try {
      final _result = await ApiClient().getResult<List<SpecListItemEntity>>(
        path: GoodsManageApiKeys.specList,
        showErrorToast: true,
      );
      return _result.data;
    } catch (error, stackTrace) {
      Logger().debug(
        'specListReq1',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 发布原价商品
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> newOriginalEvent(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.newSkuOriginalEvent,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'newOriginalEvent',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 发布全民赚佣商品
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> newRebateEvent(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.newSkuRebateEvent,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'newRebateEvent',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 发布名片商城商品
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> newInternalEvent(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.newSkuInternalRewardEvent,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'newInternalEvent',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 编辑商品信息
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> updateEventInfoReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.updateEventInfo,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'updateEventInfoReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 自卖，原价商品，编辑商品sku
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> selfSellUpdateOriginalEventSkuReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.originalUpdatePriceEventProduct,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'selfSellUpdateOriginalEventSkuReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
  /// 全民赚佣，原价商品，编辑商品sku
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> selfSellUpdateRebateEventSkuReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.rebateUpdatePriceEventProduct,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'selfSellUpdateRebateEventSkuReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
  /// 自卖，名片商城，编辑商品sku
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> selfSellUpdateInternalEventSkuReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.internalUpdatePriceEventProduct,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'selfSellUpdateInternalEventSkuReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
  /// 代理，原价商品，编辑商品sku
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> agentUpdateOriginalEventSkuReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.originalUpdatePrice,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'agentUpdateOriginalEventSkuReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
  /// 代理，全民赚佣，编辑商品sku
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> agentUpdateRebateEventSkuReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.rebateUpdatePrice,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'agentUpdateRebateEventSkuReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
  /// 代理，名片商城，编辑商品sku
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> agentUpdateInternalEventSkuReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.internalUpdatePrice,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'agentUpdateInternalEventSkuReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 新增货源（代理类型）
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> newProductReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.newAgentProduct,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'newProductReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 编辑货源信息
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> updateProductInfoReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.updateProductInfo,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'updateProductInfoReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 编辑货源库存
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> updateProductStockReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.updateProductStock,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'updateProductStockReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 编辑货源价格
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> updateProductPriceReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.updateProductPrice,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'updateProductPriceReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 货源发布商品
  /// * [params] 类型: [Map<String, dynamic>], 必填, 提交接口的参数
  /// * [eventType] 类型: [EventType], 活动类型
  /// * [isAgent] 类型: [bool], 是否发布的是代理商品
  /// 返回值 是否发布成功
  Future<bool> productNewEventReq(
      Map<String, dynamic> params, EventType eventType, bool isAgent) async {
    String strPath = GoodsManageApiKeys.newSkuEventOriginal;
    if (eventType == EventType.orginal) {
      strPath = isAgent ? GoodsManageApiKeys.newAgentSkuEventOriginal : GoodsManageApiKeys.newSkuEventOriginal;
    } else if (eventType == EventType.universalRebate) {
      strPath = isAgent ? GoodsManageApiKeys.newAgentSkuEventRebate : GoodsManageApiKeys.newSkuEventRebate;
    } else if (eventType == EventType.inreward) {
      strPath = isAgent ? GoodsManageApiKeys.newAgentSkuEventInternal : GoodsManageApiKeys.newSkuEventInternal;
    }

    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: strPath,
        query: params,
        showErrorToast: true,
        showLoading: true,
      );
      if (_result.message != null && _result.message!.isNotEmpty) {
        DSToast.show(text: _result.message);
      }
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        "productNewEventReq$strPath",
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 编辑货源物流模板
  /// * 参数
  /// 返回值 是否发布成功
  Future<bool> updateProductLogisticTempReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: GoodsManageApiKeys.updateProductLogisticTemp,
        query: params,
        showErrorToast: true,
      );
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'updateProductLogisticTempReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
}

