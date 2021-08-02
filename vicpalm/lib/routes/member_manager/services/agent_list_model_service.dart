import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/agent_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/repositories/agent_list_model_repository.dart';

/// 数据层服务
mixin AgentListModelService {
  final _agentListModelRepository = AgentListModelRepository();

  /// 获取代理商列表
  Future<ApiClientResult<AgentListModelEntity>> getAgentListModel_service({
    String merchantCode = "",
    String orderBy = "",
    String orderValue = "",
    String index = "1",
    String limit = "10",

  }) async {
    try {
      final _result = await _agentListModelRepository.getAgentListModel(merchantCode, orderBy, orderValue, index, limit);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '代理商——service',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<AgentListModelEntity>();
  }
}
