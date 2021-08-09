
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_chart_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/services/customer_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';

/// 控制器
class CustomerDetailsController extends GetxController with CustomerDetailsService  {

  final customerDetailsChartEntity = CustomerDetailsChartEntityEntity().obs;

  /// 构造
  CustomerDetailsController();



  /// 获取商家客户列表
  Future<ApiClientResult<CustomerDetailsChartEntityEntity>> getCustomerDetailsAction(
      String merchantCode,
      String customerId) async {
    try {
      final result = await getCustomerDetailsService(merchantCode:merchantCode, customerId: customerId);
      print("商家客户列表"+result.toJson().toString());
      ApiClientResult<CustomerDetailsChartEntityEntity> model = result;
      final CustomerDetailsChartEntityEntity entity = model.data!;
      customerDetailsChartEntity(entity);




      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '商家客户列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CustomerDetailsChartEntityEntity>();
  }




}