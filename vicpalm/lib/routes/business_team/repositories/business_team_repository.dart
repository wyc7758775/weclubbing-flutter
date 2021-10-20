import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_product_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_sale_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'business_team_repository.g.dart';

///请求
class BusinseeTeamRepository extends _BusinseeTeamApis {
  ///构造
  BusinseeTeamRepository() : super(ApiClient());
}

///业务团队模块相关接口
@RestApi()
abstract class BusinseeTeamApis {
  ///构造
  factory BusinseeTeamApis(Dio dio) = _BusinseeTeamApis;

  /// 查 - 企业团队管理-累计销量，累计销售额 order/team/sale
  @GET("/order/teamManage/team/sale")
  Future<ApiClientResult<BusinessTeamSaleEntity>> businseeTeamSaleRepository({
    ///storeCode
    @Query("storeCode")required String storeCode,
  });


  /// 查 - 销售排行版旗下精英
  @GET("/order/teamManage/team/listPartner")
  Future<ApiClientResult<BusinessTeamPartnerListEntity>> businseeTeamListPartnerRepository({
    ///storeCode
    @Query("storeCode")required String storeCode,
    ///合伙人code
    @Query("userCode")String? userCode,
    ///起始日期
    @Query("beginDate")String? beginDate,
    ///结束日期
    @Query("endDate")String? endDate,
    ///orderCount:销售量；commission:提成
    @Query("orderBy")String? orderBy,
    ///asc:升序；desc:降序
    @Query("rank")String? rank,
    ///搜索关键字
    @Query("searchKey")String? searchKey,
  });



  /// 查 - 企业团队管理制定合伙人的详情
  @GET("/order/teamManage/team/partnerInfo")
  Future<ApiClientResult<BusinessTeamPartnerInfoEntity>> businseeTeamPartnerInfoRepository({
    ///storeCode
    @Query("storeCode")required String storeCode,
    ///合伙人code
    @Query("userCode")required String userCode,

  });




  /// 查 - 企业团队，合伙人关联商品
  @GET("/order/teamManage/team/listProducts")
  Future<ApiClientResult<BusinessTeamProductListEntity>> businseeTeamListProductsRepository({
    ///storeCode
    @Query("storeCode")required String storeCode,
    ///合伙人code
    @Query("userCode")required String userCode,

  });



  /// 查 - 企业团队，合伙人销售订单
  @GET("/order/teamManage/team/listOrders")
  Future<ApiClientResult<BusinessTeamOrderListEntity>> businseeTeamListOrdersRepository({
    ///storeCode
    @Query("storeCode")required String storeCode,
    ///合伙人code
    @Query("userCode")required String userCode,
    ///合伙人code
    @Query("beginDate")String? beginDate,
    ///合伙人code
    @Query("endDate")String ?endDate,
    ///合伙人code
    @Query("isFinish")String? isFinish,


  });

}
