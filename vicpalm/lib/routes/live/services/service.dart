import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/post_Create_Chatroom_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/api_keys.dart';
import 'package:get/get_utils/src/extensions/dynamic_extensions.dart';
import 'dart:convert' as convert;

/// 数据层服务
mixin LiveService {
  /// 创建聊天室
  /// name 企业昵称 description描述 maxusers最大人数（默认5000） merchantCode商家code
  Future<PostCreateChatroomEntity?> postRequestCreateChatroom(
    String name,
    String description,
    int maxusers,
    String merchantCode,
  ) async {
    try {
      var objson = {
        "name": name,
        "description": description,
        'maxusers': maxusers,
        'merchantCode': merchantCode
      };
      String jsonString = convert.jsonEncode(objson);
      final _result = await ApiClient().postResult<PostCreateChatroomEntity>(
          path: LiveApiKeys.postCreateChatroom,
          query: <String, dynamic>{
            'json': jsonString,
          });
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'createChatroom,',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取推流地址
  /// chatroomId 聊天室ID
  Future<String?> getRequestPushUrl(
    String chatroomId,
  ) async {
    try {
      final _result = await ApiClient().getResult<String>(
          path: LiveApiKeys.getPushUrl,
          query: <String, dynamic>{
            'chatroomId': chatroomId,
          });
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'getPushUrl,',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }
}
