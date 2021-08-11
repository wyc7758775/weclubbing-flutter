import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/repositories/agent_details_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_chart_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/repositories/customer_details_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/repositories/career_repository.dart';

/// 数据层服务
mixin CustomerDetailsService {
  final _customerDetailsRepository = CustomerDetailsRepository();


  /// 获取合伙人列表
  Future<ApiClientResult<CustomerDetailsChartEntityEntity>>getCustomerDetailsService({
    String merchantCode = "",
    String customerId = "",
  }) async {
    try {
      final _result = await _customerDetailsRepository.getCustomerDetailsEntity(merchantCode, customerId);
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


}
