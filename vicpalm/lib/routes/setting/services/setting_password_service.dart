import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/api_keys.dart';

/// 数据层服务
mixin SettingPasswordService {
  /// app控制器
  final _appController = Get.find<AppController>();

  /// 修改登录密码
  Future<ApiClientResult<void>?> changePasswordService({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      final rsaPK = await _appController.computedRSAPublicKeyAsync;
      if (rsaPK == null) {
        return const ApiClientResult<void>(message: '获取加密信息失败');
      } else {
        final _encryptedOldPassword = rsaPK.encrypt(oldPassword);
        final _encryptedNewPassword = rsaPK.encrypt(newPassword);
        final _result = await ApiClient().postResult<void>(
          path: SettingApiKeys.changePassword,
          query: <String, String>{
            "passwordo": _encryptedOldPassword,
            "password": _encryptedNewPassword
          },
        );
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'changePasswordService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
