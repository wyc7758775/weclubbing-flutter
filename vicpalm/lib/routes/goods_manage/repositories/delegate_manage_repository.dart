import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/delegate_response.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/proxy_record.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'delegate_manage_repository.g.dart';

///  wzj 2021/9/8 17:52
///  代理管理相关接口
class DelegateManageRepository extends _DelegateManageApis {
  ///  构造
  DelegateManageRepository() : super(ApiClient());
}

///
@RestApi()
abstract class DelegateManageApis {
  ///  构造
  factory DelegateManageApis(Dio dio) = _DelegateManageApis;

  /// 我代理的商铺列表
  @GET("/order/product/agent/myStorePage")
  Future<ApiClientResult<DelegateResponse>> getStorePage({
    /// 页码
    @Query("pageIndex") required int pageIndex,

    /// 每页总数
    @Query("pageLimit") required int pageLimit,

    /// 商家code
    @Query("agentCode") required String agentCode,

    /// 不显示上架
    @Query("notOnshelf") int? notOnshelf,

    /// 状态
    @Query("statuses") String? statuses,
  });

  /// 代理我的商铺列表
  @GET("/order/product/agent/agentStorePage")
  Future<ApiClientResult<DelegateResponse>> getAgentStorePage({
    /// 页码
    @Query("pageIndex") required int pageIndex,

    /// 每页总数
    @Query("pageLimit") required int pageLimit,

    /// 商家code
    @Query("storeCode") required String storeCode,

    /// 状态
    @Query("statuses") String? statuses,
  });

  /// 代理记录 我的申请列表
  @GET("/order/product/agent/myPage")
  Future<ApiClientResult<ProxyRecord>> getMyPage({
    /// 页码
    @Query("pageIndex") required int pageIndex,

    /// 每页总数
    @Query("pageLimit") required int pageLimit,

    /// 商家code
    @Query("storeCode") String? storeCode,

    /// 代理code
    @Query("agentCode") String? agentCode,

    /// 状态 JSON.stringify([1,2,3]),
    @Query("statuses") String? statuses,

    /// 商品状态  JSON.stringify([1]),
    @Query("productStatuses") String? productStatuses,
  });

  /// 代理记录 产品代理列表（申请我的）
  @GET("/order/product/agent/agentPage")
  Future<ApiClientResult<ProxyRecord>> getAgentPage({
    /// 页码
    @Query("pageIndex") required int pageIndex,

    /// 每页总数
    @Query("pageLimit") required int pageLimit,

    /// 商品code
    @Query("productCode") String? productCode,

    /// 商家code
    @Query("storeCode") String? storeCode,

    /// agentCode
    @Query("agentCode") String? agentCode,

    /// 状态  JSON.stringify([1]),
    @Query("statuses") String? statuses,

    /// 商品状态 JSON.stringify([1,2]),
    @Query("productStatuses") String? productStatuses,
  });

  /// 取消一键代理
  @POST("/order/product/agentall/cancel")
  Future<ApiClientResult> agentAllCancel({
    /// 品牌厂商code
    @Query("storeCode") required String storeCode,

    /// 代理商code
    @Query("agentCode") required String agentCode,
  });

  /// 开启一键代理
  @POST("/order/product/agentall/save")
  Future<ApiClientResult> agentAllSave({
    /// 品牌厂商code
    @Query("storeCode") required String storeCode,

    /// 代理商code
    @Query("agentCode") required String agentCode,
  });

  ///  全部取消代理
  @POST("/order/product/agent/cancelAll")
  Future<ApiClientResult> cancelAll({
    /// 品牌厂商code
    @Query("storeCode") required String storeCode,

    /// 代理商code
    @Query("agentCode") required String agentCode,
  });

  ///  取消代理权
  @POST("/order/product/agent/rejectAll")
  Future<ApiClientResult> rejectAll({
    /// 品牌厂商code
    @Query("storeCode") required String storeCode,

    /// 代理商code
    @Query("agentCode") required String agentCode,

    /// 全部取消
    @Query("cancelAll") required String cancelAll,
  });
}
