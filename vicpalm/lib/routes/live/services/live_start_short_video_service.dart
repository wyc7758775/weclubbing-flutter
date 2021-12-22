import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_draft_info_entity.dart';
import 'package:dio_http_cache/dio_http_cache.dart';

/// 短视频数据层服务
mixin LiveStartShortVideoService {
  /// 获取短视频草稿信息
  ///
  /// 参数：
  /// * [merchantCode] : [String] - 商家代码
  /// * [isDraft] : [int] - 是否草稿
  /// * [forceRefresh] : [bool] - 是否强制刷新
  ///
  Future<LiveGetShortVideoDraftInfoEntity?> getShortVideoDraftInfoService({
    required String merchantCode,
    int isDraft = 0,
    bool forceRefresh = false,
  }) async {
    try {
      final _query = <String, dynamic>{
        'merchantCode': merchantCode,
        'isDraft': isDraft,
      };
      final _result =
          await ApiClient().getResult<LiveGetShortVideoDraftInfoEntity>(
        path: LiveShortVideoApiKeys.getShortVideoDraftInfo,
        query: _query,
        options: buildCacheOptions(
          const Duration(minutes: 5),
          primaryKey: LiveShortVideoCacheKeys.getShortVideoDraftInfo,
          subKey: _query.toString(),
          forceRefresh: forceRefresh,
        ),
      );
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getShortVideoDraftInfoService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 删除短视频
  /// wzj 2021/12/20 9:21
  ///
  /// 参数：
  ///
  /// * [id] 类型: [String], 必填 id，批量删除例子 1,2,3
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<ApiClientResult?> deleteVoid({required String id}) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
          path: LiveShortVideoApiKeys.removeShortVideoDraft,
          query: <String, String>{"ids": id});
      return _result;
    } catch (e) {
      Logger().debug("deleteVoid", error: e);
    }
  }

  /// 编辑视频
  /// wzj 2021/12/22 9:59
  ///
  /// 参数：
  ///
  ///   * [id] 类型: [String], 必填 视频id
  ///   * [merchantCode] 类型: [String], 必填 商家
  ///   * [url] 类型: [String], 必填 视频地址
  ///   * [eventCodes] 类型: [String], 必填 活动code
  ///   * [description] 类型: [String], 选填 标题
  ///   * [isDraft] 类型: [int], 选填 是否草稿
  ///
  ///
  /// 结果：
  ///
  /// * [ApiClientResult] -
  ///

  Future<ApiClientResult?> editVoid({
    required String id,
    required String merchantCode,
    required String url,
    required String eventCodes,
    required String jsonUrl,
    String? description,
    int? isDraft,
  }) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
          path: LiveShortVideoApiKeys.shortVoidEdit,
          query: <String, dynamic>{
            "id": id,
            "merchantCode": merchantCode,
            "url": url,
            "eventCodes": eventCodes,
            "jsonUrl": jsonUrl,
            "description": description,
            "isDraft": isDraft ?? 1,
          });
      return _result;
    } catch (e) {
      Logger().debug("editVoid", error: e);
    }
  }

  /// 发布视频
  /// wzj 2021/12/22 10:51
  ///
  /// 参数：
  ///
  ///   * [merchantCode] 类型: [String], 必填 商家
  ///   * [url] 类型: [String], 必填 视频地址
  ///   * [eventCodes] 类型: [String], 必填 活动code
  ///   * [description] 类型: [String], 选填 标题
  ///   * [isDraft] 类型: [int], 选填 是否草稿
  ///
  /// 结果：
  ///
  /// * [ApiClientResult]
  ///

  Future<ApiClientResult?> publishVoid({
    required String merchantCode,
    required String url,
    required String eventCodes,
    required String jsonUrl,
    String? description,
    int? isDraft,
  }) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
          path: LiveShortVideoApiKeys.shortVoidPublish,
          query: <String, dynamic>{
            "merchantCode": merchantCode,
            "url": url,
            "eventCodes": eventCodes,
            "jsonUrl": jsonUrl,
            "description": description,
            "isDraft": isDraft ?? 0,
          });
      return _result;
    } catch (e) {
      Logger().debug("publishVoid", error: e);
    }
  }
}
