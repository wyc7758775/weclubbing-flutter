
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/agent_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_clerk_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/shares_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/services/career_partner_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/services/shares_partner_details_service.dart';

/// 控制器
class PartnerDetailsController extends GetxController with CareerPtnDataService,SharesPtnDataService {

  // final clerkList = [MemberListModelList()].obs;
  // final clerkList = <MemberListModelList>[].obs;
  // final agentList = <AgentListModelList>[].obs;
  // final customerMerchantList = <CustomerMerchantListModelList>[].obs;
  // final customerClerkList = <CustomerClerkListModelList>[].obs;


  final careerPtnData = CareerPartnerDetailsModelEntity().obs;

  final sharesPtnData = SharesPartnerDetailsModelEntity().obs;
  /// 构造
  PartnerDetailsController();

  /// 获取事业合伙人详情
  Future<ApiClientResult<CareerPartnerDetailsModelEntity>> getCareerPartnerDetails(
      {String merchantCode = "",
        String userId = "",
        String merchantUserId = "",
        }) async {
    try {
      final result = await getCareerPtnData(merchantCode:merchantCode, userId:userId, merchantUserId:merchantUserId);
      print("事业合伙人详情"+result.toJson().toString());

      ApiClientResult<CareerPartnerDetailsModelEntity> model = result;
      final CareerPartnerDetailsModelEntity entity = model.data!;
      careerPtnData(entity);
      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '事业合伙人详情',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CareerPartnerDetailsModelEntity>();
  }

  /// 获取共享合伙人详情
  Future<ApiClientResult<SharesPartnerDetailsModelEntity>> getSharesPartnerDetails(
      {String merchantCode = "",
        String userId = "",
        String merchantUserId = "",
        }) async {
    try {
      final result = await getSharesPtnData(merchantCode:merchantCode, userId:userId, merchantUserId:merchantUserId);
      print("共享合伙人详情"+result.toJson().toString());
      ApiClientResult<SharesPartnerDetailsModelEntity> model = result;
      final SharesPartnerDetailsModelEntity entity = model.data!;
      sharesPtnData(entity);

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '共享合伙人详情',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<SharesPartnerDetailsModelEntity>();
  }






}