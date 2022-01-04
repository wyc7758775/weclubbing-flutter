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
mixin SettingService {
  /// app控制器
  final _appController = Get.find<AppController>();

  /// 统一的四位随机数
  final _getDeleteAccountPhoneCodeCaptchaKey = randomNumeric(4);

  /// 修改用户信息
  Future<ApiClientResult<void>?> changeUserProfileService({
    String? headimg,
    String? nickname,
    String? sex,
    String? birthday,
  }) async {
    try {
      final _result = await ApiClient().postResult<void>(
        path: SettingApiKeys.changeUserProfile,
        query: <String, dynamic>{
          'headimg': headimg,
          'nickname': nickname,
          'sex': sex,
          'birthday': birthday,
        },
      );
      if (_result.success) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'changeUserProfileService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 修改用户信息
  Future<ApiClientResult<void>?> changeUserIntroService({
    required String intro,
  }) async {
    try {
      final _result = await ApiClient().postResult<void>(
        path: SettingApiKeys.changeUserIntro,
        query: <String, dynamic>{'intro': intro},
      );
      if (_result.success) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'changeUserIntroService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取修改手机验证码
  Future<ApiClientResult<void>> getDeleteAccountPhoneCodeService(
      {required String phone}) async {
    final _url = '${Urls.apiUrl}${SettingApiKeys.getDeleteAccountPhoneCode}';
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
        path: SettingApiKeys.getDeleteAccountPhoneCode,
        query: <String, dynamic>{
          'phone': phone,
          'captcha': _decryptedSecret,
          'key': _getDeleteAccountPhoneCodeCaptchaKey,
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
        'getDeleteAccountPhoneCodeService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return const ApiClientResult<void>(message: '获取验证码失败');
  }

  /// 注销账户
  Future<ApiClientResult<void>?> deleteAccountService({
    required String captcha,
  }) async {
    try {
      // 注销申请
      final _result = await ApiClient().postResult<void>(
        path: SettingApiKeys.deleteAccountApply,
        query: <String, dynamic>{'captcha': captcha},
      );
      if (_result.success) {
        // 注销提交
        final _result2 = await ApiClient().delete<Map<String, dynamic>>(
          SettingApiKeys.deleteAccount,
        );
        return ApiClientResult<void>.fromJson(_result2.data);
      }
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'deleteAccountService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
