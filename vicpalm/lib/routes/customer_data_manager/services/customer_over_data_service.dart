import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/repositories/agent_details_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_chart_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_overview_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/repositories/customer_over_data_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/repositories/career_repository.dart';

/// 数据层服务
mixin CustomerOverDataService {
  final _customerChartDataRepositoryy = CustomerChartDataRepository();


  /// 获取客户数据首页柱状图
  Future<ApiClientResult<CustomerOverviewEntity>>getMerchantCustomerOverviewService({
    String merchantCode = "",
    String userId = "",
  }) async {
    try {
      final _result = await _customerChartDataRepositoryy.getMerchantCustomerOverviewEntity(merchantCode, userId);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '客户数据',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<CustomerOverviewEntity>();
  }

  /// 获取客户数据首页柱状图
  Future<ApiClientResult<CustomerChartDataEntity>>getCustomerChartDataService({
    String merchantCode = "",
    String type = "",
  }) async {
    try {
      final _result = await _customerChartDataRepositoryy.getCustomerChartDataEntity(merchantCode, type);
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
    return ApiClientResult<CustomerChartDataEntity>();
  }


}
