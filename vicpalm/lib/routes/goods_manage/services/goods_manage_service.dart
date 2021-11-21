import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_agent_tag_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_type_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/repositories/goods_manage_repository.dart';

/// 商品管理数据层服务
mixin GoodsManageService {
  final _goodsManageRepository = GoodsManageRepository();

  /// 获取自卖商品列表的数据
  Future<GoodsManageReponseData?> getStorePageByFilter(
      int pageIndex,
      int pageLimit,
      String statuses,
      String storeCode,
      String productStoreCode,
      int draft) async {
    try {
      final _result = await _goodsManageRepository.getStorePage(
        pageIndex,
        pageLimit,
        statuses,
        storeCode,
        productStoreCode,
        draft,
      );
      if (_result.isDataValid) {
        return _result.data!;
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

    /// 商品种类
    String? categoryCode,
  }) async {
    try {
      final _result = await _goodsManageRepository.getAgentOnSaleStorePage(
          pageIndex,
          pageLimit,
          statuses,
          storeCode,
          draft,
          userId,
          sortType,
          sourceType,
          productStoreCodeExc,
          categoryCode);
      if (_result.isDataValid) {
        return _result.data!;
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

  /// 获取代理商品中待审核的上皮列表
  Future<AgentManageReponseEntityEntity?> getAgentProductMyPageByFilter(
    int pageIndex,
    int pageLimit,
    String? tagCodes,
    String? agentCode,
    String statuses,
    String productStatuses,
  ) async {
    try {
      final _result = await _goodsManageRepository.getAgentProductMyPage(
        pageIndex,
        pageLimit,
        tagCodes,
        agentCode,
        0,
        statuses,
        productStatuses,
      );
      if (_result.isDataValid) {
        return _result.data!;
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
  Future<ProductManageReponseEntity?> getStoreProduct(int pageIndex,
      int pageLimit, String statuses, String storeCode, int? draft,
      {String? categoryCode}) async {
    try {
      final _result = await _goodsManageRepository.getStoreProduct(
          pageIndex,
          pageLimit,
          statuses,
          storeCode,
          json.encode(['agent']),
          draft,
          categoryCode);
      if (_result.isDataValid) {
        return _result.data!;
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
  /// * [countEvent] 类型: [int], 是否统计数量, 1：统计， 0：不统计
  /// * [excludeEmpty] 类型: [int], 是否排除统计没有商品的分类, 1：排除， 0：不排除
  /// * [statuses] 类型: [String], 状态列表转json
  /// * [sourceType] 类型: [String], 类型，self_sell：自卖商品，agent：代理商品
  /// * [draft] 类型: [int], 草稿箱，1,0
  Future<ProductTypeEntity?> getProductTypeListReq({
    required String statuses,
    required String storeCode,
    int countEvent = 0,
    int excludeEmpty = 0,
    String sourceType = 'self_sell',
    int draft = 0,
  }) async {
    try {
      final _result = await ApiClient().getResult<ProductTypeEntity>(
        path: GoodsManageApiKeys.getProductTypes,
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
}