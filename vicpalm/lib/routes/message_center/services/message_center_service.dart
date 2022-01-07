import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/message_center/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/message_center/models/message_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/message_center/models/message_notice_entity.dart';

///
mixin MessageCenterService {
  ///消息列表
  Future<MessageListEntity?> getMessageList({
    required int index,
    required int limit,
    required int permission, //系统/权限(0/1)
    required List<String> types, //消息类型列表json[msg.type.xx]
    required List<String>
        roles, //身份权限json[roleSaleClerk, roleSaleManager, roleMerchant, roleChannel]
    int startDT = 0, //开始时间
    int endDT = 0, //结束时间
    String mainStoreCode =
        "", //总店商家编码，传入该值后只能获取该总分店下的浏览记录，如果不是总店商家编码，则只会获取某个商家里的活动浏览记录
  }) async {
    try {
      final _result = await ApiClient().getResult<MessageListEntity>(
          showLoading: true,
          path: MessageCenterApiKeys.messageList,
          query: <String, dynamic>{
            "index": index,
            "limit": limit,
            "permission": permission,
            "types": const JsonEncoder().convert(types),
            "roles": const JsonEncoder().convert(roles),
            "startDT": startDT,
            "endDT": endDT,
            "mainStoreCode": mainStoreCode,
          });
      if (_result.success) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMessageList',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  ///消息通知类型权限列表
  Future<List<MessageNoticeEntity>?> getMessageNotice() async {
    try {
      final _result = await ApiClient().getResult<List<MessageNoticeEntity>>(
          path: MessageCenterApiKeys.messageSetting, query: <String, String>{});
      if (_result.success) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMessageNotice',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  ///消息通知类型权限设置
  Future<bool> setMessageNotice({
    required String type,
    required String status,
  }) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
          path: MessageCenterApiKeys.messageConfig,
          query: <String, String>{
            "type": type,
            "status": status,
          });
      return _result.success;
    } catch (error, stackTrace) {
      Logger().debug(
        'setMessageNotice',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  ///删除消息
  Future<Map<String, dynamic>?> deleteMessage({
    String ids = "",
  }) async {
    try {
      final _result = await ApiClient().delete<Map<String, dynamic>>(
          MessageCenterApiKeys.messageDel,
          queryParameters: <String, String>{
            "ids": ids,
          });
      return _result.data;
    } catch (error, stackTrace) {
      Logger().debug(
        'deleteMessage',
        error: error,
        stackTrace: stackTrace,
      );
    }
    // return ApiClientResult<Map<String,dynamic>>();
  }
}
