import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/agent_list_model_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'agent_list_model_repository.g.dart';

///请求
class AgentListModelRepository extends _AgentListModelApis {
  ///构造
  AgentListModelRepository() : super(ApiClient());
}

///获取代理商列表相关接口
@RestApi()
abstract class AgentListModelApis {
  ///构造
  factory AgentListModelApis(Dio dio) = _AgentListModelApis;

  /// 获取代理商列表相关接口
  @GET("/remote/radar/merchant/agentList")
  Future<ApiClientResult<AgentListModelEntity>> getAgentListModel(
      ///商家code
      @Query("merchantCode") String merchantCode,

      /// 排序（正序asc，倒序desc）
      @Query("orderBy") String orderBy,

      /// 按营业额amount、带给事业合伙人的收入parent_income、带个商家的收入merchant_income、订单量orderCount
      @Query("orderValue") String orderValue,

      /// 分页页码
      @Query("index") String index,

      /// 查询条数
      @Query("limit") String limit,



      );




}
