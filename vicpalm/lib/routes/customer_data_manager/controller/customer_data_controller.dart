
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_chart_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_chart_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/services/customer_over_data_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';

/// 控制器
class CustomerMemberDataController extends GetxController with CustomerMerchantListModelService,CustomerOverDataService  {
  final customerChartDataEntity = CustomerChartDataEntity().obs;
  final customerMerchantList = <CustomerMerchantListModelList>[].obs;

  /// 构造
  CustomerMemberDataController();


  /// 获取商家客户列表
  Future<ApiClientResult<CustomerChartDataEntity>> getCustomerChartDataAction(
      String merchantCode,
      String type) async {
    try {
      final result = await getCustomerChartDataService(merchantCode:merchantCode, type: type);
      print("商家客户列表"+result.toJson().toString());
      ApiClientResult<CustomerChartDataEntity> model = result;
      final CustomerChartDataEntity entity = model.data!;
      customerChartDataEntity(entity);




      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '商家客户列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CustomerChartDataEntity>();
  }


  /// 获取商家客户列表
  Future<ApiClientResult<CustomerMerchantListModelEntity>> getCustomerMerchantListModel(
      String merchantCode,
      String orderBy,
      String orderValue,
      String index,
      String limit) async {
    try {
      final result = await getCustomerMerchantListModel_service(merchantCode:merchantCode, orderBy:orderBy, orderValue:orderValue, index:index, limit:limit);
      print("商家客户列表"+result.toJson().toString());
      ApiClientResult<CustomerMerchantListModelEntity> model = result;
      // Loggerist<CustomerMerchantListModelList> = model.data
      CustomerMerchantListModelEntity entity = model.data!;
      print("model"+model.resultCode!);
      print("商家客户列表"+entity.xList![0].addr!);


      if (entity.xList!.length > 0){
        customerMerchantList.clear();
        customerMerchantList.addAll(entity.xList!);
        print("agentList"+customerMerchantList.toString()+customerMerchantList.length.toString());
        for(int i = 0 ; i < customerMerchantList.length ; i++){
          print(customerMerchantList[i].customer);
        }
      }


      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '商家客户列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CustomerMerchantListModelEntity>();
  }




}