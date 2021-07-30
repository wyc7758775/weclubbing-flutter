import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/pages/customer_details_page.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/agent_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_clerk_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/repositories/agent_list_model_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/repositories/customer_clerk_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/repositories/customer_merchant_repository.dart';

/// 数据层服务
mixin CustomerMerchantListModelService {
  final _repository = CustomerMerchantListModelRepository();

  /// 获取代理商列表
  Future<ApiClientResult<CustomerMerchantListModelEntity>> getCustomerMerchantListModel_service({
    String merchantCode = "",
    String orderBy = "",
    String orderValue = "",
    String index = "1",
    String limit = "10",
  }) async {
    try {
      final _result = await _repository.getCustomerMerchantListModel(merchantCode, orderBy, orderValue, index, limit);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '商家客户——service',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<CustomerMerchantListModelEntity>();
  }
}