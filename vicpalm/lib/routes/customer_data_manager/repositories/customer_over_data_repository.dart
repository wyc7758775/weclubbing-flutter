import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_chart_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/agent_list_model_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'customer_over_data_repository.g.dart';

///请求
class CustomerChartDataRepository extends _CustomerChartDataApis {
  ///构造
  CustomerChartDataRepository() : super(ApiClient());
}

///获取代理商列表相关接口
@RestApi()
abstract class CustomerChartDataApis {
  ///构造
  factory CustomerChartDataApis(Dio dio) = _CustomerChartDataApis;

  /// 获取代理商列表相关接口
  @GET("/remote/radar/merchant/getOrderChartLine")
  Future<ApiClientResult<CustomerChartDataEntity>> getCustomerChartDataEntity(
      ///商家code
      @Query("merchantCode") String merchantCode,

      /// 类型，商家(merchant)/合伙人(partner)
      @Query("type") String type,




      );




}
