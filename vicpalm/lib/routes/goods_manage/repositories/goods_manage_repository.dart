import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'goods_manage_repository.g.dart';

/// 商品管理接口请求
class GoodsManageRepository extends _GoodsManageApis {
  /// 构造
  GoodsManageRepository() : super(ApiClient());
}

///
@RestApi()
abstract class GoodsManageApis {
  /// 构造
  factory GoodsManageApis(Dio dio) = _GoodsManageApis;

  /// 获取自买商品列表
  @GET("/order/fastevent/storePage")
  Future<ApiClientResult<GoodsManageReponseData>> getStorePage(
    /// 页码
    @Query("pageIndex") int pageIndex,

    /// 每页总数
    @Query("pageLimit") int pageLimit,

    /// 商品状态
    @Query("statuses") String? statuses,

    /// 自己的企业Code，但是如果是授权的小伙子的话，就用permissionCode
    @Query("storeCode") String storeCode,

    /// 显示自己的代理产品（有这个就不传sourceType：self_sell）
    @Query("productStoreCode") String productStoreCode,

    /// 是否是草稿箱的商品
    @Query("draft") int draft,
  );

  /// 获取代理商品已发布列表 - 已发布/待审核
  @GET("/order/fastevent/storePage")
  Future<ApiClientResult<GoodsManageReponseData>> getAgentOnSaleStorePage(
    /// 页码
    @Query("pageIndex") int pageIndex,

    /// 每页总数
    @Query("pageLimit") int pageLimit,

    /// 商品状态
    @Query("statuses") String? statuses,

    /// 自己的企业Code，但是如果是授权的小伙子的话，就用permissionCode
    @Query("storeCode") String storeCode,

    /// 是否是草稿箱的商品
    @Query("draft") int draft,

    ///
    @Query("userId") String? userId,

    /// 'store'
    @Query("sortType") String? sortType,

    ///  'agent'
    @Query("sourceType") String sourceType,

    ///
    @Query("productStoreCodeExc") String? productStoreCodeExc,

    /// 商品种类
    @Query("categoryCode") String? categoryCode,
  );

  /// 还没有发布出去的代理商品  带发布/待审核
  @GET("/order/product/agent/myPage")
  Future<ApiClientResult<AgentManageReponseEntityEntity>> getAgentProductMyPage(
    /// 页码
    @Query("pageIndex") int pageIndex,

    /// 每页总数
    @Query("pageLimit") int pageLimit,

    /// 商品类别
    @Query("tagCodes") String? tagCodes,

    /// 代理人商铺Code
    @Query("agentCode") String? agentCode,

    /// 0
    @Query("self") int self,

    /// 商品状态
    @Query("statuses") String statuses,

    /// JSON.stringify([1, 2, 4])
    @Query("productStatuses") String productStatuses,
  );

  /// 获取货源商品列表 "/product/storePage"
  @GET('/order/product/storePage')
  Future<ApiClientResult<ProductManageReponseEntity>> getStoreProduct(
    /// 页码
    @Query("pageIndex") int pageIndex,

    /// 每页总数
    @Query("pageLimit") int pageLimit,

    /// 商品状态
    @Query("statuses") String statuses,

    /// 代理人商铺Code
    @Query("storeCode") String? storeCode,

    /// 0
    @Query("sourceTypes") String sourceTypes,

    /// 是否是草稿箱
    @Query("draft") int? draft,

    /// 商品类别
    @Query("categoryCode") String? categoryCode,
  );
}
