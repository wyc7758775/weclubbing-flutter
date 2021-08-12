import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/repositories/agent_details_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/repositories/career_repository.dart';

/// 数据层服务
mixin AgentDetailsService {
  final _agentDetailsRepository = AgentDetailsRepository();


  /// 获取合伙人列表
  Future<ApiClientResult<AgentDetailsDataEntity>>getAgentDetailsService({
    String merchantCode = "",
    String userId = "",
  }) async {
    try {
      final _result = await _agentDetailsRepository.getAgentDetailsRepository(merchantCode, userId);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '代理商  数据柱状图',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<AgentDetailsDataEntity>();
  }


  /// 获取合伙人列表
  Future<ApiClientResult<GoodsAnalysisListEntity>>getAgentEventListService({
    String merchantCode = "",
    String merchant_type = "",
    String code_type = "",
    String index = "",
    String limit = "",
    String orderBy = "",
    String orderValue = ""
  }) async {
    try {
      final _result = await _agentDetailsRepository.getAgentEventListRepository(merchantCode, merchant_type,code_type,index,limit,orderBy,orderValue);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '代理商  数据柱状图',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<GoodsAnalysisListEntity>();
  }


}
