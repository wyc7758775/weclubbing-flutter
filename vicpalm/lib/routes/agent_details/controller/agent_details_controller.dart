
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';

/// 控制器
class AgentDetailsController extends GetxController with AgentDetailsService  {

  final agentDetailsData = AgentDetailsDataEntity().obs;

  /// 构造
  AgentDetailsController();



  /// 获取商家客户列表
  Future<ApiClientResult<AgentDetailsDataEntity>> getAgentDetailsAction(
  {String merchantCode="",
      String userId=""}) async {
    try {
      final result = await getAgentDetailsService(merchantCode:merchantCode, userId: userId);
      print("代理商  数据柱状图"+result.toJson().toString());
      ApiClientResult<AgentDetailsDataEntity> model = result;
    final AgentDetailsDataEntity entity = model.data!;
    agentDetailsData(entity);

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '代理商  数据柱状图controller',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<AgentDetailsDataEntity>();
  }




}