
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/agent_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_clerk_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/clerk_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_clerk_list_model_service.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/shares_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/services/career_partner_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/services/shares_partner_details_service.dart';

/// 控制器
class PartnerDetailsController extends GetxController with CareerPtnDataService,SharesPtnDataService,ClerkService,CustomerClerkListModelService {

  final clerkList = <MemberListModelList>[].obs;
  final customerClerkList = <CustomerClerkListModelList>[].obs;


  final  careerPtnData = CareerPartnerDetailsModelEntity().obs;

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


  /// 获取合伙人列表
  Future<ApiClientResult<MemberListModelEntity>> getClerkListWith(
      {String merchantCode = "",
        String orderBy = "",
        String orderValue = "",
        String role = "",
        int index = 1,
        int limit = 10,
        String parentUserId = ""}) async {
    try {
      final result = await getClerkList(merchantCode:merchantCode, orderBy:orderBy, orderValue:orderValue, role:role, index:index, limit:limit,parentUserId: parentUserId);
      print(result.toJson());
      ApiClientResult<MemberListModelEntity> model = result;
      MemberListModelEntity entity = model.data!;
      print("MemberListModelEntity"+ (entity.xList!.length > 0 ? entity.xList![0].addr! : "MemberListModelEntity"));
      clerkList.clear();
      if (entity.xList!.length > 0){
        clerkList.addAll(entity.xList!);
        print("clerkList"+clerkList.toString());
      }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '合伙人列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<MemberListModelEntity>();
  }


  /// 获取合伙人客户列表
  Future<ApiClientResult<CustomerClerkListModelEntity>> getCustomerClerkListModel(
      String merchantCode,
      String orderBy,
      String orderValue,
      String index,
      String limit,
      String userId
      ) async {
    try {
      final result = await getCustomerClerkListModel_service(merchantCode: merchantCode,orderBy: orderBy,orderValue: orderValue,index: index,limit: limit,userId: userId);
      print("合伙人客户列表"+result.toJson().toString());
      ApiClientResult<CustomerClerkListModelEntity> model = result;
      // Loggerist<CustomerMerchantListModelList> = model.data
      CustomerClerkListModelEntity entity = model.data!;
      customerClerkList.clear();
      if (entity.xList!.length > 0){
        customerClerkList.addAll(entity.xList!);
        print("agentList"+customerClerkList.toString()+customerClerkList.length.toString());
        for(int i = 0 ; i < customerClerkList.length ; i++){
          print(customerClerkList[i].customer);
        }
      }
      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '合伙人客户列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CustomerClerkListModelEntity>();
  }









}