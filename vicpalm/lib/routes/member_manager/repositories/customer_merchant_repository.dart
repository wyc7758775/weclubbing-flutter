import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'customer_merchant_repository.g.dart';

///请求
class CustomerMerchantListModelRepository extends _CustomerMerchantListModelApis {
  ///构造
  CustomerMerchantListModelRepository() : super(ApiClient());
}

///获取商家客户列表相关接口
@RestApi()
abstract class CustomerMerchantListModelApis {
  ///构造
  factory CustomerMerchantListModelApis(Dio dio) = _CustomerMerchantListModelApis;

  /// 获取商家客户列表相关接口
  @GET("/remote/radar/merchant/merchantCustomerList")
  Future<ApiClientResult<CustomerMerchantListModelEntity>> getCustomerMerchantListModel(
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


      );




}
