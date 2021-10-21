
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_product_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/services/team_business_service.dart';

/// 控制器
class BusinessTeamProductListController extends GetxController with BusinessTeamService {


  final selectedIndex = 0.obs;


  /// 构造
  BusinessTeamProductListController();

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
      businessTeamProductListList.clear();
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

  // final agentDetailsData = AgentDetailsDataEntity().obs;
  final businessTeamOrderListList = <BusinessTeamOrderListList>[].obs;



  /// 企业团队，合伙人销售订单
  Future<ApiClientResult<BusinessTeamOrderListEntity>> businseeTeamOrderListAction(
      {
        String storeCode="",
        String userCode="",

      }) async {
    try {
      // if (index=="1"||index==1){
      businessTeamOrderListList.clear();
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