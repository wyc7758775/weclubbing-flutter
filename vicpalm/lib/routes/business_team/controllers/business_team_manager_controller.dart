
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';

/// 控制器
class BusinessTeamManagerController extends GetxController with AgentDetailsService  {

  final agentDetailsData = AgentDetailsDataEntity().obs;
  final goodsAnalysisList = <GoodsAnalysisListList>[].obs;


  /// 构造
  BusinessTeamManagerController();



  /// 获取代理商数据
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


  /// 获取代理商商品分析
  Future<ApiClientResult<GoodsAnalysisListEntity>> getAgentEventListAction(
      {String merchantCode = "",
        String merchant_type = "",
        String code_type = "",
        String index = "",
        String limit = "",
        String orderBy = "",
        String orderValue = ""}) async {
    try {
      final result = await getAgentEventListService(merchantCode:merchantCode, merchant_type: merchant_type,code_type: code_type,orderValue: orderValue,orderBy: orderBy,limit: limit,index: index);
      print("代理商  商品分析列表"+result.toJson().toString());
      ApiClientResult<GoodsAnalysisListEntity> model = result;
      final GoodsAnalysisListEntity entity = model.data!;
      goodsAnalysisList.clear();
      if (entity.xList!.length > 0){
        goodsAnalysisList.addAll(entity.xList!);
        print("clerkList"+goodsAnalysisList.toString());
      }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '代理商  商品分析',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<GoodsAnalysisListEntity>();
  }



}