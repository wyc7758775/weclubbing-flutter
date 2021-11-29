import 'dart:convert';
import 'dart:convert' as convert;

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/post_Create_Chatroom_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_account_manage_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_get_file_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepares_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_video_manage_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:get/get_utils/src/extensions/dynamic_extensions.dart';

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

  /// 主播端预播管理
  /// index当前页 limit页条数 chatroomId 聊天室ID
  Future<LivePushPreparesEntity?> getRecordingPrecast(
    int index,
    int limit,
    String chatroomId,
  ) async {
    // final List<LivePushPrepareEntity> groupList = [];
    try {
      final _result = await ApiClient().getResult<LivePushPreparesEntity>(
          path: LiveApiKeys.getRecordingPrecast,
          query: <String, dynamic>{
            'index': index,
            'limit': limit,
            'chatroomId': chatroomId,
          });
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'getRecordingPrecast,',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 修改直播间图片与标题
  /// description 直播间标题 bgUrl 直播间图片 chatroomId 聊天室ID
  Future<String> postUpdateChatroomInfo(
    String description,
    String bgUrl,
    String chatroomId,
  ) async {
    try {
      final _result = await ApiClient().postResult<String>(
          path: LiveApiKeys.postUpdateChatroomInfo,
          query: <String, dynamic>{
            'description': description,
            'bgUrl': bgUrl,
            'chatroomId': chatroomId,
          });
      if (_result.isDataValid) {
        return 'successful';
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'postUpdateChatroomInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return 'failure';
  }

  /// 主播端商品页面
  /// 1、pageIndex当前页 2、pageLimit页条数 3、storeCode 商家code 4、categoryCode分类code
  /// 5、excludedProductTypeCodes 隐藏虚拟物品(ios上线用) 6、hidden是否隐藏(ios上线用)
  Future<LivePushProductsEntity?> getInrewardPage(
      {required int pageIndex,
      required int pageLimit,
      required String storeCode,
      String? categoryCode,
      String? excludedProductTypeCodes,
      int? hidden}) async {
    try {
      final _result = await ApiClient().getResult<LivePushProductsEntity>(
          path: LiveApiKeys.getInrewardPage,
          query: <String, dynamic>{
            'pageIndex': pageIndex,
            'pageLimit': pageLimit,
            'storeCode': storeCode,
            'categoryCode': categoryCode,
            'excludedProductTypeCodes': excludedProductTypeCodes,
            'hidden': hidden
          });
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'getInrewardPage,',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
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

  /// 获取资料库分页列表
  ///
  /// 参数：
  /// * [userId] 类型: [String], 必填 用户id
  /// * [index] 类型: [int], 分页
  /// * [limit] 类型: [int], 分页
  /// * [fileStatus] 类型: [String], 文件状态[0:正常(默认)，1:直播可见，2:私密]
  ///
  Future<ApiClientResult<List<LivePushGetFileListItem>>> getLivePushFileList({
    required String userId,
    int index = 1,
    int limit = 10,
    String fileStatus = '1',
  }) async {
    var map = <String, dynamic>{
      'userId': userId,
      'index': index,
      'limit': limit,
      'fileStatus': fileStatus,
    };
    try {
      return ApiClient().getResult<List<LivePushGetFileListItem>>(
        path: LiveApiKeys.getLivePushFileList,
        query: map,
      );
    } on Exception catch (e) {
      Logger().debug('getEventTypeList', error: e);
    }
    return const ApiClientResult<List<LivePushGetFileListItem>>();
  }

  /// 获取直播间录播视频
  ///
  /// 参数：
  /// * [chatroomId] 类型: [String], 必填 房间id
  /// * [index] 类型: [int], 分页
  /// * [limit] 类型: [int], 分页
  ///
  Future<LivePushVideoManageEntity?> getgetVideoManage(
    int index,
    int limit,
    String chatroomId,
  ) async {
    try {
      final _result = await ApiClient().getResult<LivePushVideoManageEntity>(
          path: LiveApiKeys.getRecordingHistory,
          query: <String, dynamic>{
            'index': index,
            'limit': limit,
            'chatroomId': chatroomId,
          });
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'getRecordingPrecast,',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 获取直播间账户信息列表
  ///
  /// 参数：
  /// * [index] 类型: [int], 分页
  /// * [limit] 类型: [int], 分页
  /// * [mode] 类型: [String], 必填 模式 order/merchant
  /// * [pendingStatus] 类型: [bool], 必填 待入账
  ///
  Future<LivePushAccountManageEntity?> getAccountManage(int index, int limit,
      {String mode = 'order', bool pendingStatus = true}) async {
    try {
      final _result = await ApiClient().getResult<LivePushAccountManageEntity>(
          path: LiveApiKeys.getLiveUserSettlements,
          query: <String, dynamic>{
            'index': index,
            'limit': limit,
            'mode': mode,
            'pendingStatus': pendingStatus
          });
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'getRecordingPrecast,',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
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
}
