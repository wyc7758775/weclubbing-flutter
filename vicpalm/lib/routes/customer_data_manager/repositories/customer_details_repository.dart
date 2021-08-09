import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_chart_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_chart_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/agent_list_model_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'customer_details_repository.g.dart';

///请求
class CustomerDetailsRepository extends _CustomerDetailsApis {
  ///构造
  CustomerDetailsRepository() : super(ApiClient());
}

///获取代理商列表相关接口
@RestApi()
abstract class CustomerDetailsApis {
  ///构造
  factory CustomerDetailsApis(Dio dio) = _CustomerDetailsApis;

  /// 获取代理商列表相关接口
  @GET("/remote/radar/merchant/getCustomerChartLine")
  Future<ApiClientResult<CustomerDetailsChartEntityEntity>> getCustomerDetailsEntity(
      ///商家code
      @Query("merchantCode") String merchantCode,

      /// 客户Id
      @Query("customerId") String customerId,




      );

  /// 获取代理商列表相关接口
  @GET("/remote/collect/getCustomerDetail")
  Future<ApiClientResult<CustomerDetailsInfoEntity>> getCustomerDetailEntity(
      ///商家code
      @Query("merchantCode") String merchantCode,

      /// 用户id
      @Query("userId") String userId,

      /// 客户userId
      @Query("customerId") String customerId,


      );


  // /// 获取代理商列表相关接口
  // @GET("/remote/collect/getCustomerSources")
  // Future<ApiClientResult<CustomerDetailsChartEntityEntity>> getCustomerSourcesEntity(
  //     ///商家code
  //     @Query("merchantCode") String merchantCode,
  //     /// 用户id
  //     @Query("userId") String userId,
  //
  //     /// 客户userId
  //     @Query("customerId") String customerId,
  //     /// 客户userId
  //     @Query("batch") String batch,
  //
  //     );

// /// 获取代理商列表相关接口
// @GET("/remote/radar/merchant/customerOtp")
// Future<ApiClientResult<CustomerDetailsChartEntityEntity>> getCustomerOtpEntity(
//     ///商家code
//     @Query("merchantCode") String merchantCode,
//     /// 用户id
//     @Query("userId") String userId,
//
//     );

// /// 获取代理商列表相关接口
// @GET("/remote/radar/merchant/customerOtp")
// Future<ApiClientResult<CustomerDetailsChartEntityEntity>> getCustomerOtpEntity(
//     ///商家code
//     @Query("merchantCode") String merchantCode,
//     /// 用户的Id，商家进来传商家的userId,合伙人进来传合伙人的userId
//     @Query("userId") String userId,
// ///客户Id
//     @Query("customerId") String customerId,
// ///商家进来传2,合伙人进来传1
//     @Query("userType") String userType,
// ///第几页
//     @Query("index") String index,
// ///分页偏移量
//     @Query("limit") String limit,
// ///正序asc，倒序desc
//     @Query("orderBy") String orderBy,
// ///按浏览量views，分享量shares
//     @Query("orderValue") String orderValue,
//
//
//
//     );


}
