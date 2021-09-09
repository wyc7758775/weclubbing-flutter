import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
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
  Future<ApiClientResult> getStorePage({
    /// 页码
    @Query("pageIndex") required int pageIndex,

    /// 每页总数
    @Query("pageLimit") required int pageLimit,

    /// 商家code
    @Query("agentCode") required String agentCode,

    /// 不显示上架
    @Query("notOnshelf") String notOnshelf,

    /// 状态
    @Query("statuses") String statuses,
  });

  /// 代理我的商铺列表
  @GET("/order/product/agent/agentStorePage")
  Future<ApiClientResult> getAgentStorePage({
    /// 页码
    @Query("pageIndex") required int pageIndex,

    /// 每页总数
    @Query("pageLimit") required int pageLimit,

    /// 商家code
    @Query("storeCode") required String storeCode,

    /// 状态
    @Query("statuses") String? statuses,
  });
}
