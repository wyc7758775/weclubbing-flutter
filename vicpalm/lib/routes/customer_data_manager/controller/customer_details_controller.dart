
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_chart_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_info_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_opt_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_source_array_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/services/customer_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';

/// 控制器
class CustomerDetailsController extends GetxController with CustomerDetailsService  {

  final customerDetailsChartEntity = CustomerDetailsChartEntityEntity().obs;
  final customerDetailsInfoDataEntity = CustomerDetailsInfoDataEntity().obs;
  final customerSourceArrayEntity = CustomerSourceArrayEntity().obs;
  final customerOptEntity = CustomerOptEntity().obs;
  /// 构造
  CustomerDetailsController();



  /// 获取柱状图数据
  Future<ApiClientResult<CustomerDetailsChartEntityEntity>> getCustomerDetailsEchartAction(
      String merchantCode,
      String customerId) async {
    try {
      final result = await getCustomerDetailsChartService(merchantCode:merchantCode, customerId: customerId);
      print("获取客户概况柱状图数据"+result.toJson().toString());
      ApiClientResult<CustomerDetailsChartEntityEntity> model = result;
      final CustomerDetailsChartEntityEntity entity = model.data!;
      customerDetailsChartEntity(entity);
      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '获取客户概况柱状图数据',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CustomerDetailsChartEntityEntity>();
  }

  /// 获取客户信息batch
  Future<ApiClientResult<CustomerDetailsInfoDataEntity>>
      getCustomerDetailsAction(
          {String merchantCode = "",
          String customerId = "",
          String userId = "",
          String userType = ""}) async {
    try {
      final result = await getCustomerDetailsService(merchantCode:merchantCode, customerId: customerId,userId: userId,userType: userType);
      print("获取客户信息batch"+result.toJson().toString());
      ApiClientResult<CustomerDetailsInfoDataEntity> model = result;
      final CustomerDetailsInfoDataEntity entity = model.data!;
      customerDetailsInfoDataEntity(entity);

      if (customerDetailsInfoDataEntity != null &&
          customerDetailsInfoDataEntity.value !=
              null &&
          customerDetailsInfoDataEntity.value.user !=
              null &&
          customerDetailsInfoDataEntity.value.user!
              .batch != null &&
          customerDetailsInfoDataEntity.value.user!
              .batch!.length > 0) {
        getCustomerSourcesAction(
            merchantCode: merchantCode,
            customerId: customerId,
            userId: userId,
            batch: customerDetailsInfoDataEntity.value.user!.batch.toString());
      //   try {
      //     final result2 = await getCustomerSourcesService(
      //         merchantCode: merchantCode,
      //         userId: userId,
      //         customerId: customerId,
      //         batch:
      //             customerDetailsInfoDataEntity.value.user!.batch.toString());
      //     ApiClientResult<CustomerSourceArrayEntity> model = result2;
      //     final CustomerSourceArrayEntity entity2 = model.data!;
      //     customerSourceArrayEntity(entity2);
      //   } catch (error, stackTrace) {
      //     Logger().debug(
      //       '溯源',
      //       error: error,
      //       stackTrace: stackTrace,
      //     );
      //   }
      }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '获取客户信息batch',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CustomerDetailsInfoDataEntity>();
  }


  /// 溯源
  Future<ApiClientResult<dynamic>> getCustomerSourcesAction(
      {
        String merchantCode = "",
        String customerId = "",
        String batch = "",
        String userId = "",
      }) async {
    try {
      final result = await getCustomerSourcesService(merchantCode:merchantCode, customerId: customerId,userId: userId,batch: batch);
      print("溯源"+result.toJson().toString());
      ApiClientResult<dynamic> model = result;
      // final CustomerSourceArrayEntity entity = model.data!;
      // customerSourceArrayEntity(entity);
      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '溯源',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<dynamic>();
  }

  /// 使用记录
  Future<ApiClientResult<CustomerOptEntity>> getCustomerOtpAction(
      {
        String merchantCode = "",
        String userId = "",
      }) async {
    try {
      final result = await getCustomerOtpService(merchantCode:merchantCode,userId: userId);
      print("使用记录"+result.toJson().toString());
      ApiClientResult<CustomerOptEntity> model = result;
      final CustomerOptEntity entity = model.data!;
      customerOptEntity(entity);
      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '使用记录',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CustomerOptEntity>();
  }

  /// 记录
  Future<ApiClientResult<dynamic>> getCustomerOtpListAction(
      {
        String merchantCode = "",
        String customerId = "",
        String userType = "",
        String userId = "",
        String orderBy = "",
        String orderValue = "",
        String index = "",
        String limit = "",
      }) async {
    try {
      final result = await getCustomerOtpListService(merchantCode:merchantCode,userId: userId,userType: userType,customerId: customerId,orderValue: orderValue,orderBy: orderBy,limit: limit,index: index);
      print("记录"+result.toJson().toString());
      ApiClientResult<dynamic> model = result;
      final dynamic entity = model.data!;
      // customerDetailsChartEntity(entity);
      return result;
    }catch (error, stackTrace) {
      Logger().debug(
        '记录',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<dynamic>();
  }




}