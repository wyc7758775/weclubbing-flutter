import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/repositories/agent_details_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/repositories/career_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/repositories/subbranch_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/models/sys_msg_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/models/sys_msg_noti_entity.dart';



// REMOTE_URL + "/personal/msg/page/filter"
// REMOTE_URL + "/biz/user/msg/setting/list"
// REMOTE_URL + "/biz/user/msg/setting/set"
/// 数据层服务
mixin SysMessageService {

  ///消息列表
  Future<ApiClientResult<dynamic>>msgListService({
    required String index,
    required String limit,
    required String permission,//系统/权限(0/1)
    String types="",//消息类型列表json[msg.type.xx]
    String roles="",//身份权限json[roleSaleClerk, roleSaleManager, roleMerchant, roleChannel]
    int startDT=0,//开始时间
    int endDT=0,//结束时间
    String mainStoreCode="",//总店商家编码，传入该值后只能获取该总分店下的浏览记录，如果不是总店商家编码，则只会获取某个商家里的活动浏览记录
  }) async {
    try {
      final _result = await ApiClient()
          .getResult<SysMsgEntity>(path: "/remote/personal/msg/page/filter",query: <String,dynamic>{
        "index":index,
        "limit":limit,
        "permission":permission,
        "types":types,
        "roles":roles,
        "startDT":startDT,
        "endDT":endDT,
        "mainStoreCode":mainStoreCode,
      });
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        '消息列表',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }

  ///消息通知类型权限列表
  Future<ApiClientResult<dynamic>>msgNotiListService() async {
    try {
      final _result = await ApiClient()
          .getResult<List<SysMsgNotiEntity>>(path: "/remote/biz/user/msg/setting/list",query: <String,String>{

      });
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        '消息通知类型权限列表',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }

  ///消息通知类型权限设置
  Future<ApiClientResult<dynamic>>msgNotiSettingService({
    required String type,
    required String status,
  }) async {
    try {
      final _result = await ApiClient()
          .postResult<dynamic>(path: "/remote/biz/user/msg/setting/set",query: <String,String>{
        "type":type,
        "status":status,
      });
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        '消息通知类型权限设置',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }


  ///删除消息
  Future<Map<String,dynamic>?>deleteMsgService({
     String ids="",
  }) async {
    try {
      final _result = await ApiClient()
          .delete<Map<String,dynamic>>("/remote/personal/msg",queryParameters: <String,String>{
        "ids":ids,
      });
      return _result.data;
    } catch (error, stackTrace) {
      Logger().debug(
        '删除消息',
        error: error,
        stackTrace: stackTrace,
      );
    }
    // return ApiClientResult<Map<String,dynamic>>();
  }



}
