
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
class MemberManagerController extends GetxController with ClerkService,AgentListModelService,CustomerClerkListModelService,CustomerMerchantListModelService  {
  /// 构造
  MemberManagerController();

  /// 获取合伙人列表
  Future<ApiClientResult<MemberListModelEntity>> getClerkListWith(
      String merchantCode,
      String orderBy,
      String orderValue,
      String role,
      String index,
      String limit,
      String parentUserId) async {
    try {
      final result = await getClerkList(merchantCode:merchantCode, orderBy:orderBy, orderValue:orderValue, role:role, index:index, limit:limit, parentUserId:parentUserId);
      print(result.toJson());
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
      String index,
      String limit) async {
    try {
      final result = await getAgentListModel_service(merchantCode:merchantCode, orderBy:orderBy, orderValue:orderValue, index:index, limit:limit);
      print(""+result.toJson().toString());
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
      final result = await getCustomerMerchantListModel_service(merchantCode:merchantCode, orderBy:orderBy, orderValue:orderValue, index:index, limit:limit);
      print(""+result.toJson().toString());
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
      final result = await getCustomerClerkListModel_service(merchantCode: merchantCode,orderBy: orderBy,orderValue: orderValue,index: index,limit: limit,userId: userId);
      print(""+result.toJson().toString());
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