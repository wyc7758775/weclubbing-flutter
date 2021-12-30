import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/api_keys.dart';
import 'package:random_string/random_string.dart';

/// 数据层服务
mixin SettingPasswordService {
  /// app控制器
  final _appController = Get.find<AppController>();

  /// 统一的四位随机数
  final _getResetPayPasswordCaptchaKey = randomNumeric(4);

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
            'passwordo': _encryptedOldPassword,
            'password': _encryptedNewPassword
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

  /// 验证支付密码
  Future<ApiClientResult<bool>?> checkPayPasswordService({
    required String pin,
  }) async {
    try {
      final rsaPK = await _appController.computedRSAPublicKeyAsync;
      if (rsaPK == null) {
        return const ApiClientResult<bool>(message: '获取加密信息失败', data: false);
      }
      final _result = await ApiClient().postResult<bool>(
        path: SettingApiKeys.checkPayPassword,
        query: <String, String>{'pin': rsaPK.encrypt(pin)},
      );
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'checkPayPasswordService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 修改支付密码
  Future<ApiClientResult<void>?> changePayPasswordService({
    String? oldPin,
    required String newPin,
  }) async {
    try {
      final rsaPK = await _appController.computedRSAPublicKeyAsync;
      if (rsaPK == null) {
        return const ApiClientResult<void>(message: '获取加密信息失败');
      }
      final _query = <String, String>{'newPin': rsaPK.encrypt(newPin)};
      if (oldPin != null && oldPin.isNotEmpty) {
        _query['oldPin'] = rsaPK.encrypt(oldPin);
      }
      final _result = await ApiClient().postResult<dynamic>(
        path: SettingApiKeys.changePayPassword,
        query: _query,
      );
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'changePayPasswordService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取重置密码验证码
  Future<ApiClientResult<void>> getResetPayPasswordPhoneCodeService(
      {required String phone}) async {
    final _url = '${Urls.apiUrl}${SettingApiKeys.getResetPayPasswordPhoneCode}';
    try {
      final _rsaEncryptedSalt16 = await _appController.rsaEncryptedSalt16Async;
      if (_rsaEncryptedSalt16 == null) {
        return const ApiClientResult<void>(message: '获取加密信息失败');
      }
      // 加密
      final _encryptedUrl = _appController.salt16EncryptorEncrypt(_url);
      // 获取手机验证码秘钥
      final _result = await ApiClient().postResult<String>(
        path: SignApiKeys.getCaptchaSecret,
        query: <String, dynamic>{
          'url': _encryptedUrl,
          'key': _rsaEncryptedSalt16,
        },
      );
      // 有效判断
      if (!_result.isDataValid) {
        return ApiClientResult<void>(
          message: _result.message ?? '获取验证码秘钥失败',
        );
      }
      // 解密
      final _secret = _result.data!;
      final _decryptedSecret = _appController.salt16EncryptorDecrypt(_secret);
      // 获取手机验证码
      final _result2 = await ApiClient().postResult<String>(
        path: SettingApiKeys.getResetPayPasswordPhoneCode,
        query: <String, dynamic>{
          'phone': phone,
          'captcha': _decryptedSecret,
          'key': _getResetPayPasswordCaptchaKey,
        },
      );
      // 有效判断, 成功与否 data 为空，所以这里使用 success
      if (!_result2.success) {
        return ApiClientResult<void>(
          message: _result2.message ?? '获取验证码失败',
        );
      }
      return ApiClientResult(
        result: _result2.result,
        resultCode: _result2.resultCode,
        message: _result2.message,
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getResetPayPasswordPhoneCodeService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return const ApiClientResult<void>(message: '获取验证码失败');
  }

  /// 重置密码
  Future<ApiClientResult<void>> resetPayPasswordService({
    // 验证码
    required String captcha,
    // 密码
    required String pin,
  }) async {
    try {
      final _rsaPK = await _appController.computedRSAPublicKeyAsync;
      final _rsaEncryptedSalt16 = await _appController.rsaEncryptedSalt16Async;
      if (_rsaPK == null || _rsaEncryptedSalt16 == null) {
        return const ApiClientResult<void>(message: '获取加密信息失败');
      }
      final _encryptedPassword = _rsaPK.encrypt(pin);
      final _result = await ApiClient().postResult<String>(
        path: SettingApiKeys.resetPayPassword,
        query: <String, dynamic>{
          'captcha': captcha,
          'pin': _encryptedPassword,
          'key': _rsaEncryptedSalt16,
        },
      );
      // 有效判断, 成功与否 data 为空，所以这里使用 success
      if (_result.success) {
        return ApiClientResult(
          result: true,
          resultCode: _result.resultCode,
          message: _result.message,
        );
      }
      return ApiClientResult<void>(
        resultCode: _result.resultCode,
        message: _result.message ?? '重置失败',
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'resetPayPasswordService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return const ApiClientResult<void>(message: '重置失败');
  }
}
