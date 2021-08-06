
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/agent_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_clerk_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/agent_list_model_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/clerk_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_clerk_list_model_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';

/// 控制器
class ViewMoreMemberController extends GetxController with ClerkService,AgentListModelService,CustomerClerkListModelService,CustomerMerchantListModelService  {

  // final clerkList = [MemberListModelList()].obs;
  final clerkList = <MemberListModelList>[].obs;
  final agentList = <AgentListModelList>[].obs;
  final customerMerchantList = <CustomerMerchantListModelList>[].obs;
  final customerClerkList = <CustomerClerkListModelList>[].obs;

  /// 构造
  ViewMoreMemberController();

  /// 获取合伙人列表
  Future<ApiClientResult<MemberListModelEntity>> getClerkListWithAll(
      {String merchantCode="",
        String orderBy="",
        String orderValue="",
        String role="",
        int index=1,
        int limit=10,
        String parentUserId=""}) async {
    try {
      if (index==1){
        clerkList.clear();
      }
      final result = await getClerkListAll(merchantCode:merchantCode, orderBy:orderBy, orderValue:orderValue, role:role, index:index, limit:limit);
      print(result.toJson());
      ApiClientResult<MemberListModelEntity> model = result;
      MemberListModelEntity entity = model.data!;
      print("model"+model.resultCode!);
      print("MemberListModelEntity"+ (entity.xList!.length > 0 ? entity.xList![0].addr! : "MemberListModelEntity"));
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

  /// 获取合伙人列表
  Future<ApiClientResult<MemberListModelEntity>> getClerkListWith(
      {String merchantCode="",
      String orderBy="",
      String orderValue="",
      String role="",
      int index=1,
      int limit=10,
      String parentUserId=""}) async {
    try {
      if (index==1){
        clerkList.clear();
      }
      final result = await getClerkList(merchantCode:merchantCode, orderBy:orderBy, orderValue:orderValue, role:role, index:index, limit:limit,parentUserId: parentUserId);
      print(result.toJson());
      ApiClientResult<MemberListModelEntity> model = result;
      MemberListModelEntity entity = model.data!;
      print("model"+model.resultCode!);
      print("MemberListModelEntity"+ (entity.xList!.length > 0 ? entity.xList![0].addr! : "MemberListModelEntity"));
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

  /// 获取代理商列表
  Future<ApiClientResult<AgentListModelEntity>> getAgentListModel(
      String merchantCode,
      String orderBy,
      String orderValue,
      int index,
      int limit) async {
    try {
      if (index==1){
        agentList.clear();
      }
      final result = await getAgentListModel_service(merchantCode:merchantCode, orderBy:orderBy, orderValue:orderValue, index:index, limit:limit);
      print(""+result.toJson().toString());

      ApiClientResult<AgentListModelEntity> model = result;
      AgentListModelEntity entity = model.data!;
      print("model"+model.resultCode!);
      print("AgentListModelEntity"+ (entity.xList!.length > 0 ? entity.xList![0].address! : "AgentListModelEntity"));
      if (entity.xList!.length > 0){
        agentList.addAll(entity.xList!);
        print("agentList"+agentList.toString()+agentList.length.toString());
        for(int i = 0 ; i < agentList.length ; i++){
          print(agentList[i].merchantName);
        }
      }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '代理商列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<AgentListModelEntity>();
  }


  /// 获取商家客户列表
  Future<ApiClientResult<CustomerMerchantListModelEntity>> getCustomerMerchantListModel(
      String merchantCode,
      String orderBy,
      String orderValue,
      String index,
      String limit) async {
    try {
      if (index=="1"){
        customerMerchantList.clear();
      }
      final result = await getCustomerMerchantListModel_service(merchantCode:merchantCode, orderBy:orderBy, orderValue:orderValue, index:index, limit:limit);
      print("商家客户列表"+result.toJson().toString());
      ApiClientResult<CustomerMerchantListModelEntity> model = result;
      // Loggerist<CustomerMerchantListModelList> = model.data
      CustomerMerchantListModelEntity entity = model.data!;
      print("model"+model.resultCode!);
      print("商家客户列表"+entity.xList![0].addr!);


      if (entity.xList!.length > 0){

        customerMerchantList.addAll(entity.xList!);
        print("agentList"+customerMerchantList.toString()+customerMerchantList.length.toString());
        for(int i = 0 ; i < customerMerchantList.length ; i++){
          print(customerMerchantList[i].customer);
        }
      }


      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '商家客户列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CustomerMerchantListModelEntity>();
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
      if (index=="1"){
        customerClerkList.clear();
      }
      final result = await getCustomerClerkListModel_service(merchantCode: merchantCode,orderBy: orderBy,orderValue: orderValue,index: index,limit: limit,userId: userId);
      print("合伙人客户列表"+result.toJson().toString());
      ApiClientResult<CustomerClerkListModelEntity> model = result;
      // Loggerist<CustomerMerchantListModelList> = model.data
      CustomerClerkListModelEntity entity = model.data!;
      print("model"+model.resultCode!);
      print("合伙人客户列表"+entity.xList![0].addr!);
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