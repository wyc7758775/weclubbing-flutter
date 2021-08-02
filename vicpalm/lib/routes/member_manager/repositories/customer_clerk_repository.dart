import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_clerk_list_model_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'customer_clerk_repository.g.dart';

///请求
class CustomerClerkListModelRepository extends _CustomerClerkListModelApis {
  ///构造
  CustomerClerkListModelRepository() : super(ApiClient());
}

///获取合伙人客户列表相关接口
@RestApi()
abstract class CustomerClerkListModelApis {
  ///构造
  factory CustomerClerkListModelApis(Dio dio) = _CustomerClerkListModelApis;

  /// 获取合伙人客户列表相关接口
  @GET("/remote/radar/clerk/clerkCustomerList")
  Future<ApiClientResult<CustomerClerkListModelEntity>> getCustomerClerkListModel(
      ///商家code
      @Query("merchantCode") String merchantCode,

      /// 排序（正序asc，倒序desc）
      @Query("orderBy") String orderBy,

      /// 按营业额amount，绑定时间time
      @Query("orderValue") String orderValue,

      /// 分页页码
      @Query("index") String index,

      /// 查询条数
      @Query("limit") String limit,

      /// 用户id，获取谁的用户就传谁的userId
      @Query("userId") String userId

      );




}
