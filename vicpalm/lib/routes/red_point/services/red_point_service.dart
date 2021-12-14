import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/red_point/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/red_point/models/get_red_points_entity.dart';

/// 数据层服务
mixin RedPointService {
  /// 获取红点数据
  Future<GetRedPointsEntity?> getRedPointsService() async {
    try {
      final _result = await ApiClient().getResult<GetRedPointsEntity>(
        path: RedPointCacheKeys.getRedPoints,
      );
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getRedPoints',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
