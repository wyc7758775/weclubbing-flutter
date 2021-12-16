import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:dio_http_cache/dio_http_cache.dart';

/// 数据层服务
mixin MemberCardDetailsService {
  /// 会员卡详情
  Future<ApiClientResult<MemberCardDetailsEntity>?>
      getMemberCardDetailsService({
    required String userCode,
    required String vipStoreCode,
    bool forceRefresh = false,
  }) async {
    try {
      final _query = <String, dynamic>{
        'userCode': userCode,
        'vipStoreCode': vipStoreCode,
      };
      return ApiClient().getResult<MemberCardDetailsEntity>(
        path: MemberCardManagerApiKeys.getMemberCardDetails,
        query: _query,
        options: buildCacheOptions(
          const Duration(minutes: 5),
          primaryKey: MemberCardManagerCacheKeys.getMemberCardDetails,
          subKey: _query.toString(),
          forceRefresh: forceRefresh,
        ),
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getMemberCardDetails',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
