import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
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
}
// pageIndex: this.pageIndex,
// pageLimit: this.pageLimit,
// statuses: JSON.stringify(this.state.statuses),
// storeCode: this.storeCode,
// sourceTypes: JSON.stringify(['agent']),
// draft: this.state.draft
