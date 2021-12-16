import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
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
}
