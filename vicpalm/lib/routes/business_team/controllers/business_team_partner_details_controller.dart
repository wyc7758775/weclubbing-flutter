
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_product_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/services/team_business_service.dart';

/// 控制器
class BusinessTeamPartnerDetailsController extends GetxController with BusinessTeamService {


  final selectedIndex = 0.obs;


  /// 构造
  BusinessTeamPartnerDetailsController();

  final businessTeamPartnerInfoEntity = BusinessTeamPartnerInfoEntity().obs;
  // final goodsAnalysisList = <GoodsAnalysisListList>[].obs;



  /// 企业团队管理制定合伙人的详情
  Future<ApiClientResult<BusinessTeamPartnerInfoEntity>> businseeTeamPartnerInfoAction(
      {String storeCode="",
        String userCode=""
      }) async {
    try {
      final result = await businseeTeamPartnerInfoService(storeCode:storeCode,userCode:userCode);
      print("企业团队管理制定合伙人的详情"+result.toJson().toString());
      ApiClientResult<BusinessTeamPartnerInfoEntity> model = result;
      final BusinessTeamPartnerInfoEntity entity = model.data!;
      businessTeamPartnerInfoEntity(entity);

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '企业团队管理制定合伙人的详情',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<BusinessTeamPartnerInfoEntity>();
  }

// final agentDetailsData = AgentDetailsDataEntity().obs;
  final businessTeamProductListList = <BusinessTeamProductListList>[].obs;



  /// 企业团队，合伙人关联商品
  Future<ApiClientResult<BusinessTeamProductListEntity>> businseeTeamProductListAction(
      {
        String storeCode="",
        String userCode="",

      }) async {
    try {
      // if (index=="1"||index==1){
      //   businessTeamPartnerListList.clear();
      // }
      final result = await businseeTeamListProductsService(storeCode:storeCode,userCode:userCode);
      print("企业团队，合伙人关联商品"+result.toJson().toString());
      ApiClientResult<BusinessTeamProductListEntity> model = result;
      final BusinessTeamProductListEntity entity = model.data!;

      if (entity.xList!.length > 0){
        businessTeamProductListList.addAll(entity.xList!);
        print("clerkList"+businessTeamProductListList.toString());
      }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '企业团队，合伙人关联商品',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<BusinessTeamProductListEntity>();
  }


  final businessTeamOrderListList = <BusinessTeamOrderListList>[].obs;
  /// 企业团队，合伙人销售订单
  Future<ApiClientResult<BusinessTeamOrderListEntity>> businseeTeamOrderListAction(
      {
        String storeCode="",
        String userCode="",

      }) async {
    try {
      // if (index=="1"||index==1){
      //   businessTeamPartnerListList.clear();
      // }
      final result = await businseeTeamListOrdersService(storeCode:storeCode,userCode:userCode);
      print("企业团队，合伙人销售订单"+result.toJson().toString());
      ApiClientResult<BusinessTeamOrderListEntity> model = result;
      final BusinessTeamOrderListEntity entity = model.data!;

      if (entity.xList!.length > 0){
        businessTeamOrderListList.addAll(entity.xList!);
        print("clerkList"+businessTeamOrderListList.toString());
      }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '企业团队，合伙人销售订单',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<BusinessTeamOrderListEntity>();
  }


}