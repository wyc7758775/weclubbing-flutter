import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_spec_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/category_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_agent_tag_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_type_entity.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 商品管理数据层服务
mixin GoodsManageService {
  /// 获取自卖商品列表的数据
  Future<GoodsManageReponseData?> getStorePageByFilter({
    required int pageIndex,
    required int pageLimit,
    required String statuses,
    required int draft,
    String? keyword,
    String? storeCode,
    String? productStoreCode,
    String? categoryCode,
  }) async {
    try {
      Map<String, dynamic> params = <String, dynamic>{};
      params["pageIndex"] = pageIndex;
      params["pageLimit"] = pageLimit;
      params["statuses"] = statuses;
      params["draft"] = draft;
      if (storeCode != null) params["storeCode"] = storeCode;
      if (productStoreCode != null) params["productStoreCode"] = productStoreCode;
      if (keyword != null) params["keyword"] = keyword;
      if (categoryCode != null) params["categoryCode"] = categoryCode;
      final _result = await ApiClient().getResult<GoodsManageReponseData>(
        path: GoodsManageApiKeys.getFastEventStorePage,
        query: params,
      );
      if (_result.data != null) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getStorePageByFilter',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取代理商品中自卖商品列表的数据
  Future<GoodsManageReponseData?> getAgentOnSaleStorePageByFilter(
    int pageIndex,
    int pageLimit,
    String statuses,
    String storeCode,
    int draft, {
    String? userId,
    String sortType = 'store',
    String sourceType = 'agent',
    String? productStoreCodeExc,
    String? keyword,
    /// 商品种类
    String? categoryCode,
  }) async {
    try {
      Map<String, dynamic> params = <String, dynamic>{};
      params["pageIndex"] = pageIndex;
      params["pageLimit"] = pageLimit;
      params["statuses"] = statuses;
      params["draft"] = draft;
      params["storeCode"] = storeCode;
      params["sortType"] = sortType;
      params["sourceType"] = sourceType;
      if (productStoreCodeExc != null) params["productStoreCodeExc"] = productStoreCodeExc;
      if (categoryCode != null) params["categoryCode"] = categoryCode;
      if (userId != null) params["userId"] = userId;
      if (keyword != null) params["keyword"] = keyword;
      final _result = await ApiClient().getResult<GoodsManageReponseData>(
        path: GoodsManageApiKeys.getFastEventStorePage,
        query: params,
      );
      if (_result.data != null) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getAgentOnSaleStorePageByFilter',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取代理商品中待审核的商品列表
  Future<AgentManageReponseEntityEntity?> getAgentProductMyPageByFilter({
    required int pageIndex,
    required int pageLimit,
    required String statuses,
    required String productStatuses,
    String? tagCodes,
    String? agentCode,
    String? keyword,
    int self = 0,
  }) async {
    try {
      Map<String, dynamic> params = <String, dynamic>{};
      params["pageIndex"] = pageIndex;
      params["pageLimit"] = pageLimit;
      params["statuses"] = statuses;
      params["productStatuses"] = productStatuses;
      params["self"] = self;
      if (keyword != null) params["keyword"] = keyword;
      if (tagCodes != null) params["tagCodes"] = tagCodes;
      if (agentCode != null) params["agentCode"] = agentCode;

      final _result =
          await ApiClient().getResult<AgentManageReponseEntityEntity>(
        path: GoodsManageApiKeys.getProductAgentMyPage,
        query: params,
      );
      if (_result.data != null) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getAgentProductMyPageByFilter',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取货源列表
  Future<ProductManageReponseEntity?> getStoreProduct({
    required int pageIndex,
    required int pageLimit,
    required String statuses,
    String? storeCode,
    String? keyword,
    int? draft,
    String? categoryCode,
    int? hidden,
  }) async {
    try {
      Map<String, dynamic> params = <String, dynamic>{};
      params["pageIndex"] = pageIndex;
      params["pageLimit"] = pageLimit;
      params["statuses"] = statuses;
      params["sourceTypes"] = json.encode(['agent']);
      if (storeCode != null) params["storeCode"] = storeCode;
      if (keyword != null) params["keyword"] = keyword;
      if (draft != null) params["draft"] = draft;
      if (categoryCode != null) params["categoryCode"] = categoryCode;
      if (hidden != null) params["hidden"] = hidden;

      final _result =
      await ApiClient().getResult<ProductManageReponseEntity>(
        path: GoodsManageApiKeys.getProductStorePage,
        query: params,
      );
      if (_result.data != null) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getStoreProduct',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取商品分类
  /// * 参数
  ///
  /// * [storeCode] 类型: [String], 必填, 用户商家code，后期加上权限管理的话就是管理的商家code
  /// * [countEvent] 类型: [int], 是否统计数量, 1：统计， 0：不统计
  /// * [excludeEmpty] 类型: [int], 是否排除统计没有商品的分类, 1：排除， 0：不排除
  /// * [statuses] 类型: [String], 状态列表转json
  /// * [sourceType] 类型: [String], 类型，self_sell：自卖商品，agent：代理商品
  /// * [draft] 类型: [int], 草稿箱，1,0
  Future<List<EventTypesTypeList>?> getEventTypeListReq({
    required String statuses,
    required String storeCode,
    int countEvent = 0,
    int excludeEmpty = 1,
    String sourceType = 'self_sell',
    int draft = 0,
  }) async {
    try {
      final _result = await ApiClient().getResult<EventTypesEntity>(
        path: GoodsManageApiKeys.getEventTypes,
        query: <String, dynamic>{
          "storeCode": storeCode,
          "countEvent": countEvent,
          "excludeEmpty": excludeEmpty,
          "statuses": statuses,
          "sourceType": sourceType,
          "draft": draft,
        },
      );
      if (_result.data != null) {
        return _result.data!.typeList;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getEventTypeListReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取商品分类
  Future<CategoryListEntity?> getEventTypeListParamsReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().getResult<CategoryListEntity>(
        path: GoodsManageApiKeys.getEventTypes,
        query: params,
      );
      if (_result.data != null) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getEventTypeListReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取代理行业分类
  /// * 参数
  ///
  /// * [agentCode] 类型: [String], 用户商家code，后期加上权限管理的话就是管理的商家code
  /// * [statuses] 类型: [String], 状态列表转json 1:待审核 2:通过
  Future<List<ProductAgentTagListEntity>?> getAgentTagListTypeListReq({
    required String statuses,
    required String agentCode,
  }) async {
    try {
      final _result = await ApiClient().getResult<List<ProductAgentTagListEntity>?>(
        path: GoodsManageApiKeys.getTagList,
        query: <String, dynamic>{
          "agentCode": agentCode,
          "statuses": statuses,
          "productStatuses": json.encode([1, 2, 4]),
          "self": 0,
        },
      );
      if (_result.data != null) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getEventTypeListReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取货源分类
  /// * 参数
  ///
  /// * [storeCode] 类型: [String], 必填, 用户商家code，后期加上权限管理的话就是管理的商家code
  /// * [countProduct] 类型: [int], 是否统计数量, 1：统计， 0：不统计
  /// * [excludeEmpty] 类型: [int], 是否排除统计没有商品的分类, 1：排除， 0：不排除
  /// * [statuses] 类型: [String], 状态列表转json
  /// * [showHidden] 类型: [int], 隐藏标识 1：私密， 0：公开
  Future<ProductTypeEntity?> getProductTypeListReq({
    required String statuses,
    required String storeCode,
    int countProduct = 0,
    int excludeEmpty = 1,
    int? showHidden,
  }) async {
    try {
      Map<String, dynamic> params = <String, dynamic>{};
      params["storeCode"] = storeCode;
      params["countProduct"] = countProduct;
      params["excludeEmpty"] = excludeEmpty;
      params["statuses"] = statuses;
      params["typeCodes"] = json.encode(['logistics', 'service', 'deposit', 'virtual']);
      params["agency"] = 1;
      if (showHidden != null) params["showHidden"] = showHidden;

      final _result = await ApiClient().getResult<ProductTypeEntity>(
        path: GoodsManageApiKeys.getProductTypes,
        query: params,
      );
      if (_result.data != null) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'ProductTypeEntity',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取货源分类
  Future<CategoryListEntity?> getProductTypeListParamsReq(Map<String, dynamic> params) async {
    try {
      final _result = await ApiClient().getResult<CategoryListEntity>(
        path: GoodsManageApiKeys.getProductTypes,
        query: params,
      );
      if (_result.data != null) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'ProductTypeEntity',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 更新商品状态，上下架
  /// * 参数
  ///
  /// * [eventCode] 类型: [String], 商品code
  /// * [status] 类型: [int], 1：上架， 2：下架
  Future<bool> eventUpdateStatus(String eventCode, int status) async {
    try {
      final _result = await ApiClient().postResult<Map<String, dynamic>>(
        path: GoodsManageApiKeys.eventUpdateStatus,
        showLoading: true,
        query: <String, dynamic>{
          "eventCode": eventCode,
          "status": status,
        },
      );
      DSToast.show(text: _result.message, multiline: true, maxLines: 2);
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'eventUpdateStatus',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 删除商品
  /// * 参数
  ///
  /// * [eventCode] 类型: [String], 商品code
  /// * [typeCode] 类型: [String], 商品类型，typeCode
  Future<bool> eventCancel(String eventCode, String typeCode) async {
    try {
      String pathStr = "";
      if (typeCode == "original") {
        pathStr = GoodsManageApiKeys.originalEventCancel;
      } else if (typeCode == "inreward") {
        pathStr = GoodsManageApiKeys.internalRewardEventCancel;
      } else if (typeCode == "universalRebate") {
        pathStr = GoodsManageApiKeys.rebateEventCancel;
      }
      if (pathStr.isNotEmpty) {
        final _result = await ApiClient().postResult<Map<String, dynamic>>(
          path: pathStr,
          showLoading: true,
          query: <String, dynamic>{
            "eventCode": eventCode,
          },
        );
        DSToast.show(text: _result.message, multiline: true, maxLines: 2);
        return _result.result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'eventCancel',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 取消代理
  /// * 参数
  ///
  /// * [productAgentCode] 类型: [String], code
  Future<bool> eventAgent(String productAgentCode) async {
    try {
      final _result = await ApiClient().postResult<Map<String, dynamic>>(
        path: GoodsManageApiKeys.productCancelAgent,
        showLoading: true,
        query: <String, dynamic>{
          "productAgentCode": productAgentCode,
        },
      );
      DSToast.show(text: _result.message, multiline: true, maxLines: 2);
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'eventAgent',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 货源上下架
  /// * 参数
  ///
  /// * [productCode] 类型: [String], 货源code
  /// * [status] 类型: [int], 1：上架， 2：下架
  Future<bool> productUpdateStatus(String productCode, int status) async {
    try {
      final _result = await ApiClient().postResult<Map<String, dynamic>>(
        path: GoodsManageApiKeys.productSetOpenAndClose,
        showLoading: true,
        query: <String, dynamic>{
          "productCode": productCode,
          "status": status,
        },
      );
      DSToast.show(text: _result.message, multiline: true, maxLines: 2);
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'productUpdateStatus',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 删除货源
  /// * 参数
  ///
  /// * [productCode] 类型: [String], 货源code
  Future<bool> productCancel(String productCode) async {
    try {
      final _result = await ApiClient().postResult<Map<String, dynamic>>(
        path: GoodsManageApiKeys.productCancel,
        showLoading: true,
        query: <String, dynamic>{
          "productCode": productCode,
        },
      );
      DSToast.show(text: _result.message, multiline: true, maxLines: 2);
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'productCancel',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 请求智能名片是否能发布商品
  /// * 参数
  ///
  /// * [storeCode] 类型: [String], 商家code
  /// 返回结果：true：可以发布，false：不可以发布
  Future<bool> check365AllowPushEventReq(String storeCode) async {
    try {
      final _result = await ApiClient().getResult<Map<String, dynamic>>(
        path: GoodsManageApiKeys.check365AllowPushEvent,
        showLoading: true,
        query: <String, dynamic>{
          "storeCode": storeCode,
        },
      );
      return _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'check365AllowPushEvent',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取商品信息
  Future<GetGoodsInfoResponseData?> getGoodsInfoReq(
      String eventCode) async {
    try {
      // 获取商品信息
      final _result = await ApiClient().getResult<GetGoodsInfoResponseData>(
          path: GoodsApi.goodsInfo,
          query: <String, String>{"eventCode": eventCode});
      if (_result.data != null) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getGoodsInfoReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取货源信息
  Future<GoodsSourceEntity?> getProductInfoReq(String productCode) async {
    try {
      // 获取货源信息
      final _result = await ApiClient().getResult<GoodsSourceEntity>(
          path: GoodsApi.productInfo,
          query: <String, String>{"productCode": productCode});
      if (_result.data != null) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getProductInfoReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取商品sku信息
  Future<List<GetGoodsSpecListResponseData>?> getProductSpecListReq(
      String productCode) async {
    try {
      // 获取商品信息
      final _result = await ApiClient().getResult<List<GetGoodsSpecListResponseData>>(
          path: GoodsApi.goodsSkuList,
          query: <String, String>{"productCode": productCode});
      if (_result.data != null) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getProductSpecListReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }
}