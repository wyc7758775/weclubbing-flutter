import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/chatroom_info.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_account_manage_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_get_file_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepares_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_video_manage_entity.dart';
import 'package:dio_http_cache/dio_http_cache.dart';
import 'package:get/get_utils/src/extensions/dynamic_extensions.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 直播数据层服务
mixin LivePushService {
  /// 主播端预播管理
  ///
  /// 参数：
  /// * [chatroomId] 类型: [String], 必填 房间id
  /// * [index] 类型: [int], 分页
  /// * [limit] 类型: [int], 分页
  ///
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
        'getRecordingPrecast',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 主播端商品页面
  ///
  /// 参数：
  /// * [pageIndex] 类型: [int], 分页
  /// * [pageLimit] 类型: [int], 分页
  /// * [storeCode] 类型: [String], 商家code
  /// * [categoryCode] 类型: [String], 分类code
  /// * [excludedProductTypeCodes] 类型: [String], 隐藏虚拟物品(ios上线用)
  /// * [hidden] 类型: [String], 是否隐藏(ios上线用)
  ///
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
        'getInrewardPage',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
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
    final _map = <String, dynamic>{
      'userId': userId,
      'index': index,
      'limit': limit,
      'fileStatus': fileStatus,
    };
    try {
      return ApiClient().getResult<List<LivePushGetFileListItem>>(
        path: LiveApiKeys.getLivePushFileList,
        query: _map,
        options: buildCacheOptions(
          const Duration(minutes: 5),
          primaryKey: 'getLivePushFileList',
          subKey: _map.toString(),
        ),
      );
    } on Exception catch (e) {
      Logger().debug('getLivePushFileList', error: e);
    }
    return const ApiClientResult<List<LivePushGetFileListItem>>();
  }

  /// 获取直播间录播视频列表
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
        'getRecordingHistory',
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
        'getLiveUserSettlements,',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 开启录制任务
  ///
  /// 参数
  ///
  /// * [templateId] 类型: [String], 录制模板id
  /// * [chatroomId] 类型: [String], 直播间id
  /// - [fileName] 类型: [String], 文件名称
  /// - [fileBg] 类型: [String], 封面
  ///
  /// 结果
  ///
  Future<ApiClientResult<void>?> startRecordingTaskService({
    required String templateId,
    required String chatroomId,
    String? fileName,
    String? fileBg,
  }) async {
    try {
      return ApiClient().postResult<void>(
        path: LiveApiKeys.startRecordingTask,
        query: <String, dynamic>{
          'templateId': templateId,
          'chatroomId': chatroomId,
          'fileName': fileName,
          'fileBg': fileBg,
        },
      );
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'startRecordingTask',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 停止录制任务
  ///
  /// 参数
  ///
  /// * [chatroomId] 类型: [String], 直播间id
  ///
  /// 结果
  ///
  Future<ApiClientResult<void>?> stopRecordingTaskService({
    required String chatroomId,
  }) async {
    try {
      return ApiClient().postResult<void>(
        path: LiveApiKeys.stopRecordingTask,
        query: <String, dynamic>{
          'chatroomId': chatroomId,
        },
      );
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'stopRecordingTask',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 新增与编辑预播
  /// 参数：
  ///  *  [title] 类型: [String], 必填 标题
  ///  *  [bgUrl]类型: [String], 必填  封面
  ///  *  [beginTime] 类型: [String], 必填 预播时间
  ///  *  [chatroomId] 类型: [String], 新增必填，编辑不填 房间ID
  ///  *  [id] 类型: [String], 新增不填，编辑必填 文件ID
  ///
  Future<bool> getAddandEditorPrepare(
      {required String title,
      required String bgUrl,
      required int beginTime,
      String? chatroomId,
      String? id}) async {
    var map = <String, dynamic>{
      'title': title,
      'bgUrl': bgUrl,
      'beginTime': beginTime,
      'chatroomId': chatroomId,
      'id': id,
    };
    try {
      String apiKeys = chatroomId != null
          ? LiveApiKeys.postAddPrecastInsert
          : LiveApiKeys.postEditorPrecastUpdate;
      final _result = await ApiClient()
          .postResult<Map<String, dynamic>>(path: apiKeys, query: map);
      if (_result.message != null) {
        DSToast.show(text: _result.message);
      }
      if (_result.isDataValid) {
        return true;
      }
    } on Exception catch (e) {
      Logger().debug('getAddandEditorPrepare', error: e);
    }
    return false;
  }

  /// 删除预播
  /// 参数：
  ///  *  [id] 类型: [String], 必填 文件ID
  ///
  Future<bool> getDeletePrepare({required String id}) async {
    var map = <String, dynamic>{
      'id': id,
    };
    try {
      final _result = await ApiClient().postResult<Map<String, dynamic>>(
          path: LiveApiKeys.postDeletePrecastUpdate, query: map);
      if (_result.message != null) {
        DSToast.show(text: _result.message);
      }
      if (_result.isDataValid) {
        return true;
      }
    } on Exception catch (e) {
      Logger().debug('postDeletePrecastUpdate', error: e);
    }
    return false;
  }

  /// 获取直播间人数
  ///
  /// 参数：
  /// * [chatroomId] 类型: [String], 聊天室ID
  ///
  Future<ApiClientResult<dynamic>?> getLivePeopleCount(
    String chatroomId,
  ) async {
    try {
      return ApiClient().getResult<dynamic>(
        path: LiveApiKeys.getLivePeopleCount,
        query: <String, dynamic>{
          'chatroomId': chatroomId,
        },
      );
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'getLivePeopleCount',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 修改录播图片与标题
  ///
  /// 参数：
  /// * [ fileId] 类型: [String], 录播标题
  /// * [ fileName] 类型: [String], 录播图片
  /// * [fileBg] 类型: [String], 录播ID
  ///
  Future<ApiClientResult<Map<String, dynamic>>?> postLiveRecordingFile(
    String fileId,
    String fileName,
    String fileBg,
  ) async {
    try {
      return ApiClient().postResult<Map<String, dynamic>>(
        path: LiveApiKeys.getLiveRecordingFile,
        query: <String, dynamic>{
          'fileId': fileId,
          'fileName': fileName,
          'fileBg': fileBg,
        },
      );
    } catch (error, stackTrace) {
      error.printError();
      Logger().debug(
        'postLiveRecordingFile',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 删除录播
  /// 参数：
  ///  *  [fileId] 类型: [String], 必填 文件ID
  ///
  Future<ApiClientResult<Map<String, dynamic>>?> postLiveRecordingDelete(
      String fileId) async {
    var map = <String, dynamic>{
      'fileId': fileId,
    };
    try {
      return ApiClient().postResult<Map<String, dynamic>>(
          path: LiveApiKeys.postLiveRecordingDelete, query: map);
    } on Exception catch (e) {
      Logger().debug('postLiveRecordingDelete', error: e);
    }
  }

  /// 设置视频为播放源
  /// 参数：
  ///  *  [chatroomId] 类型: [String], 必填 直播间ID
  ///  *  [fileId] 类型: [String], 必填 文件ID
  ///  *  [recordingUrl] 类型: [String], 必填 播放链接
  ///
  Future<ApiClientResult<Map<String, dynamic>>?> postLiveRecordingSetPlay(
      String chatroomId, String fileId, String recordingUrl) async {
    var map = <String, dynamic>{
      'chatroomId': chatroomId,
      'fileId': fileId,
      'recordingUrl': recordingUrl
    };
    try {
      return ApiClient().postResult<Map<String, dynamic>>(
          path: LiveApiKeys.postLiveRecordingSetPlay, query: map);
    } on Exception catch (e) {
      Logger().debug('postLiveRecordingSetPlay', error: e);
    }
  }

  /// 停止播放源
  /// 参数：
  ///  *  [chatroomId] 类型: [String], 必填 直播间ID
  ///
  Future<ApiClientResult<Map<String, dynamic>>?> postLiveRecordingStopPlay(
      String chatroomId) async {
    var map = <String, dynamic>{
      'chatroomId': chatroomId,
    };
    try {
      return ApiClient().postResult<Map<String, dynamic>>(
          path: LiveApiKeys.postLiveRecordingStopPlay, query: map);
    } on Exception catch (e) {
      Logger().debug('postLiveRecordingStopPlay', error: e);
    }
  }
}
