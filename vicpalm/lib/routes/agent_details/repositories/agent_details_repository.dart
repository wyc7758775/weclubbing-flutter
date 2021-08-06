import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'agent_details_repository.g.dart';

///请求
class AgentDetailsRepository extends _AgentDetailsApis {
  ///构造
  AgentDetailsRepository() : super(ApiClient());
}

///获取合伙人相关接口
@RestApi()
abstract class AgentDetailsApis {
  ///构造
  factory AgentDetailsApis(Dio dio) = _AgentDetailsApis;

  /// 获取合伙人列表
  @GET("/remote/radar/merchant/data/overView")
  Future<ApiClientResult<AgentDetailsDataEntity>> getAgentDetailsRepository(
      ///商家code
      @Query("merchantCode") String merchantCode,


      /// 用户Id
      @Query("userId") String userId,



      );


  /// 获取合伙人列表
  @GET("/remote/radar/merchant/eventList")
  Future<ApiClientResult<GoodsAnalysisListEntity>> getAgentEventListRepository(
      ///商家code
      @Query("merchantCode") String merchantCode,
      ///商家类型，是代理商agent，或是品牌商家store
      @Query("merchant_type") String merchant_type,
      ///商品类型event，产品类型product
      @Query("code_type") String code_type,
      ///第几页
      @Query("index") String index,
      ///分页偏移量
      @Query("limit") String limit,
      ///正序asc，倒序desc
      @Query("orderBy") String orderBy,
      ///按浏览量views，按分享量shares，按营业额amount
      @Query("orderValue") String orderValue,





      );



}
