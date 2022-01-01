import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/setting_get_authentication_info_entity.dart';

/// 数据层服务
mixin SettingAuthenticationCenterService {
  /// 获取认证状态
  Future<ApiClientResult<SettingGetAuthenticationInfoData>?>
      getAuthenticationInfoService({required String type}) async {
    try {
      final _query = <String, dynamic>{'type': type};
      final _result =
          await ApiClient().getResult<SettingGetAuthenticationInfoData>(
        path: SettingApiKeys.getAuthenticationInfo,
        query: _query,
      );
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'getAuthenticationInfoService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
