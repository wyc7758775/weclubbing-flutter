import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_goods_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_list_entity.dart';
import 'package:dio_http_cache/dio_http_cache.dart';

/// 视频列表数据层服务
mixin LiveStartVideoListService {
  /// 获取短视频列表
  ///
  /// 参数：
  /// * [merchantCode] : [String] - 商家代码
  /// * [isDraft] : [int] - 是否草稿
  /// * [pageIndex] : [int] - 页数
  /// * [pageLimit] : [int] - 一页数量
  ///
  Future<LiveGetShortVideoListEntity?> getShortVideoListService({
    required String merchantCode,
    int isDraft = 0,
    int pageIndex = 1,
    int pageLimit = 20,
  }) async {
    try {
      final _query = <String, dynamic>{
        'merchantCode': merchantCode,
        'isDraft': isDraft,
        'pageIndex': pageIndex,
        'pageLimit': pageLimit,
      };
      final _result = await ApiClient().getResult<LiveGetShortVideoListEntity>(
        path: LiveShortVideoApiKeys.getShortVideoList,
        query: _query,
      );
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getShortVideoListService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 删除短视频草稿
  ///
  /// 参数：
  /// * [ids] : [String] - id列表字符串(以 , 拼接)
  ///
  Future<ApiClientResult<dynamic>?> removeShortVideoDraftService({
    required String ids,
  }) async {
    try {
      final _query = <String, dynamic>{'ids': ids};
      return ApiClient().postResult<dynamic>(
        path: LiveShortVideoApiKeys.removeShortVideoDraft,
        query: _query,
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'removeShortVideoDraftService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取短视频商品列表
  Future<LiveGetShortVideoGoodsListEntity?> getShortVideoGoodsListService({
    int pageIndex = 1,
    int pageLimit = 20,
    required String storeCode,
    bool forceRefresh = false,
  }) async {
    try {
      final _query = <String, dynamic>{
        'pageIndex': pageIndex,
        'pageLimit': pageLimit,
        'storeCode': storeCode,
        'statuses': json.encode([1]),
        'productStatus': json.encode([1]),
        // 排除名片商城
        'excludedTypeCodes': json.encode(['inreward']),
      };
      final _result =
          await ApiClient().getResult<LiveGetShortVideoGoodsListEntity>(
        path: LiveShortVideoApiKeys.getShortVideoGoodsList,
        query: _query,
        options: buildCacheOptions(
          const Duration(minutes: 5),
          primaryKey: LiveShortVideoCacheKeys.getShortVideoGoodsList,
          subKey: _query.toString(),
          forceRefresh: forceRefresh,
        ),
      );
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getShortVideoGoodsListService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
