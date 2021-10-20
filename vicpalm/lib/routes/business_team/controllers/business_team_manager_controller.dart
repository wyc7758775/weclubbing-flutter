
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_sale_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/services/team_business_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';

/// 控制器
class BusinessTeamManagerController extends GetxController with BusinessTeamService  {

  final businessTeamSaleEntity = BusinessTeamSaleEntity().obs;
  final goodsAnalysisList = <GoodsAnalysisListList>[].obs;


  /// 构造
  BusinessTeamManagerController();



  /// 企业团队管理-累计销量，累计销售额
  Future<ApiClientResult<BusinessTeamSaleEntity>> businseeTeamSaleAction(
      {String storeCode="",
       }) async {
    try {
      final result = await businseeTeamSaleService(storeCode:storeCode);
      print("企业团队管理-累计销量，累计销售额"+result.toJson().toString());
      ApiClientResult<BusinessTeamSaleEntity> model = result;
      final BusinessTeamSaleEntity entity = model.data!;
      businessTeamSaleEntity(entity);

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '企业团队管理-累计销量，累计销售额',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<BusinessTeamSaleEntity>();
  }



  // final agentDetailsData = AgentDetailsDataEntity().obs;
  final businessTeamPartnerListList = <BusinessTeamPartnerListList>[].obs;



  /// 销售排行版旗下精英
  Future<ApiClientResult<BusinessTeamPartnerListEntity>> businseeTeamPartnerListAction(
      {
        String storeCode="",
        String userCode="",
        String beginDate="",
        String endDate="",
        String orderBy="",
        String rank="",
        String searchKey="",
      }) async {
    try {
      // if (index=="1"||index==1){
        businessTeamPartnerListList.clear();
      // }
      final result = await businseeTeamListPartnerService(storeCode:storeCode,userCode:userCode,beginDate: beginDate,endDate: endDate,orderBy: orderBy,rank: rank,searchKey: searchKey);
      print("销售排行版旗下精英"+result.toJson().toString());
      ApiClientResult<BusinessTeamPartnerListEntity> model = result;
      final BusinessTeamPartnerListEntity entity = model.data!;

      if (entity.xList!.length > 0){
        businessTeamPartnerListList.addAll(entity.xList!);
        print("clerkList"+businessTeamPartnerListList.toString());
      }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '销售排行版旗下精英',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<BusinessTeamPartnerListEntity>();
  }



}