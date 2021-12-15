import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:dio_http_cache/dio_http_cache.dart';

/// 数据层服务
mixin MemberCardListService {
  /// 会员卡列表
  Future<ApiClientResult<MemberCardListEntity>?> getMemberCardListService({
    required String userCode,
    int index = 1,
    int limit = 20,
    String? filter,
  }) async {
    final _query = <String, dynamic>{
      'userCode': userCode,
      'index': index,
      'limit': limit,
    };
    final _filter = filter?.trim();
    if (_filter != null && _filter.isNotEmpty) {
      _query['filter'] = _filter;
    }
    try {
      final _result = await ApiClient().getResult<MemberCardListEntity>(
        path: MemberCardManagerApiKeys.getMemberCardList,
        query: _query,
        options: buildCacheOptions(
          const Duration(minutes: 5),
          primaryKey: MemberCardManagerCacheKeys.getMemberCardLis,
          subKey: _query.toString(),
        ),
      );
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMemberCardListService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
