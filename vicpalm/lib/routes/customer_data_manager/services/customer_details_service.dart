import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/repositories/agent_details_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_chart_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_info_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_opt_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_source_array_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/repositories/customer_details_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/repositories/career_repository.dart';

/// 数据层服务
mixin CustomerDetailsService {
  final _customerDetailsRepository = CustomerDetailsRepository();


  /// 客户详情Echart数据
  Future<ApiClientResult<CustomerDetailsChartEntityEntity>>getCustomerDetailsChartService({
    String merchantCode = "",
    String customerId = "",
  }) async {
    try {
      final _result = await _customerDetailsRepository.getCustomerDetailsChartEntity(merchantCode, customerId);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '合伙人——Service',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<CustomerDetailsChartEntityEntity>();
  }

  /// 详细信息，获取batch
  Future<ApiClientResult<CustomerDetailsInfoDataEntity>>getCustomerDetailsService({
    String merchantCode = "",
    String customerId = "",
    String userId = "",
    String userType = ""
  }) async {
    try {
      final _result = await _customerDetailsRepository.getCustomerDetailsEntity(merchantCode, customerId,userId,userType);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '获取batch——Service',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<CustomerDetailsInfoDataEntity>();
  }

  /// 溯源
  Future<ApiClientResult<dynamic>>getCustomerSourcesService({
    String merchantCode = "",
    String customerId = "",
    String batch = "",
    String userId = "",
  }) async {
    try {
      final _result = await _customerDetailsRepository.getCustomerSourcesEntity(merchantCode, customerId,userId,batch);
      print("溯源Service"+_result.toJson().toString());
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '溯源——Service',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }

  /// 使用记录
  Future<ApiClientResult<CustomerOptEntity>>getCustomerOtpService({
    String merchantCode = "",
    String userId = "",
  }) async {
    try {
      final _result = await _customerDetailsRepository.getCustomerOtpEntity(merchantCode, userId);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '合伙人——Service',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<CustomerOptEntity>();
  }

  /// 记录
  Future<ApiClientResult<dynamic>>getCustomerOtpListService({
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
      final _result = await _customerDetailsRepository.getCustomerOtpListEntity(merchantCode, userId,customerId,userType,index,limit,orderBy,orderValue);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '合伙人——Service',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }


}
