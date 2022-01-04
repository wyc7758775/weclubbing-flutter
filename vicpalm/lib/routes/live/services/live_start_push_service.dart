import 'dart:convert';
import 'dart:convert' as convert;

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/post_Create_Chatroom_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/chatroom_info.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_start_get_recording_template_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:get/get_utils/src/extensions/dynamic_extensions.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 开始直播数据层服务
mixin LiveStartPushService {
  /// 创建聊天室
  ///
  /// 参数：
  /// * [maxusers] 类型: [int], 最大人数（默认5000
  /// * [name] 类型: [String], 企业昵称
  /// * [description] 类型: [String], 描述
  /// * [merchantCode] 类型: [String], 商家code
  ///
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
      if (_result.isDataValid && _result.data!.id != null) {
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

  /// 获取聊天室详情
  ///
  /// 参数：
  ///
  /// * [id] 类型: [String], 必填 主播用户id
  ///
  /// 结果：
  ///
  /// * [ChatroomInfo] - 如果为null则返回空的实体
  ///
  Future<ChatroomInfo> getChatroomInfo({required String id}) async {
    try {
      final _result = await ApiClient().getResult<ChatroomInfo>(
          path: LiveApiKeys.chatroomInfo,
          query: <String, String>{"userId": id});
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getChatroomInfo", error: e);
    }
    return ChatroomInfo();
  }

  /// 获取推流地址
  ///
  /// 参数：
  /// * [chatroomId] 类型: [String], 聊天室ID
  ///
  Future<String?> getRequestPushUrl(
    String chatroomId,
  ) async {
    try {
      final _result = await ApiClient().getResult<String>(
          path: LiveApiKeys.getPushUrl,
          query: <String, dynamic>{
            'chatroomId': chatroomId,
          });
      if (_result.isDataValid && _result.data!.isNotEmpty) {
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

  /// 修改直播间图片与标题
  ///
  /// 参数：
  /// * [description] 类型: [String], 直播间标题
  /// * [bgUrl] 类型: [String], 直播间图片
  /// * [chatroomId] 类型: [String], 聊天室ID
  ///
  Future<ApiClientResult<Map<String, dynamic>>?> postUpdateChatroomInfo(
    String description,
    String bgUrl,
    String chatroomId,
  ) async {
    try {
      return ApiClient().postResult<Map<String, dynamic>>(
        path: LiveApiKeys.postUpdateChatroomInfo,
        query: <String, dynamic>{
          'description': description,
          'bgUrl': bgUrl,
          'chatroomId': chatroomId,
        },
      );
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'postUpdateChatroomInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取企业已发布商品类型
  /// 参数：
  /// * [merchantCode] 类型: [String], 必填 商家code   hidden
  ///
  Future<CompanyGoodsType?> getCompanyGoodsTypeList(
      {required String merchantCode}) async {
    var map = <String, dynamic>{
      'storeCode': merchantCode,
      'countEvent': 0,
      'excludeEmpty': 1,
      'statuses': json.encode([1]),
      'productStatuses': json.encode([1]),
      'typeCodes': json.encode(['inreward']),
    };
    try {
      final _result = await ApiClient().getResult<CompanyGoodsType>(
          path: LiveApiKeys.getEventTypeList, query: map);

      if (_result.isDataValid) {
        return _result.data;
      }
    } on Exception catch (e) {
      Logger().debug('getEventTypeList', error: e);
    }
  }

  /// 获取录制模板列表
  Future<ApiClientResult<List<LiveStartGetRecordingTemplateListEntity>>?>
      getRecordingTemplateListService() async {
    try {
      final _result = await ApiClient()
          .getResult<List<LiveStartGetRecordingTemplateListEntity>>(
              path: LiveApiKeys.getRecordingTemplateList);
      if (_result.isDataValid && _result.data!.isNotEmpty) {
        return _result;
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'getRecordingTemplateListService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 设置房间私有（公有）属性
  ///
  /// 参数：
  /// * [isPrivate] 类型: [int], 0关闭，1打开
  /// * [chatroomId] 类型: [String], 房间ID
  /// * [password] 类型: [String], 房间ID，关闭时不需要
  ///
  Future<bool> postSetChatroomPrivate(int isPrivate, String chatroomId,
      {String? password}) async {
    try {
      final _result = await ApiClient().postResult<Map<String, dynamic>>(
          path: LiveApiKeys.setChatroomPrivate,
          query: <String, dynamic>{
            'isPrivate': isPrivate,
            'chatroomId': chatroomId,
            'password': password
          });
      return _result.result;
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'setChatroomPrivate',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 企业详情
  ///
  /// 参数：
  ///
  /// * [code] 类型: [String], 企业code
  ///
  Future<MerchantInfo> getMerchantInfo({String? code}) async {
    try {
      final _result = await ApiClient().getResult<MerchantInfo>(
        path: LiveApiKeys.merchantInfo,
        query: <String, String>{'merchantCode': code ?? ''},
      );
      return _result.data != null ? _result.data! : MerchantInfo();
    } catch (e) {
      Logger().debug("getMerchantInfo", error: e);
    }
    return MerchantInfo();
  }
}
