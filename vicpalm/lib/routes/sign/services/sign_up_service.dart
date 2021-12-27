import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/dc/dc.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_response_entity.dart';
import 'package:random_string/random_string.dart';

/// 数据层服务
mixin SignUpService {
  /// app控制器
  final _appController = Get.find<AppController>();

  /// 统一的四位随机数
  final _getSignUpPhoneCaptchaKey = randomNumeric(4);

  /// 已校验的验证码
  String _signUpPhoneValidCaptcha = '';

  /// 获取手机注册验证码
  Future<DC<bool>> getSignUpPhoneCodeService({required String phone}) async {
    final _url = '${Urls.apiUrl}/remote/valid/phone/captcha/client';
    try {
      final _rsaEncryptedSalt16 = await _appController.rsaEncryptedSalt16Async;
      if (_rsaEncryptedSalt16 == null) {
        return DC.error(message: '获取加密信息失败');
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
        return DC.error(
          code: _result.resultCode,
          message: _result.message ?? '获取验证码秘钥失败',
        );
      }
      // 解密
      final _secret = _result.data!;
      final _decryptedSecret = _appController.salt16EncryptorDecrypt(_secret);
      // 获取手机验证码
      final _result2 = await ApiClient().postResult<String>(
        path: SignApiKeys.getSignUpPhoneCaptcha,
        query: <String, dynamic>{
          'phone': phone,
          'captcha': _decryptedSecret,
          'key': _getSignUpPhoneCaptchaKey,
        },
      );
      // 有效判断, 成功与否 data 为空，所以这里使用 success
      if (!_result2.success) {
        return DC.error(
          code: _result2.resultCode,
          message: _result2.message ?? '获取验证码失败',
        );
      }
      return DC.data(
        data: true,
        code: _result2.resultCode,
        message: _result2.message,
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getSignUpPhoneCodeService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DC.error(message: '获取验证码失败');
  }

  /// 校验手机验证码
  Future<DC<bool>> signUpPhoneValidCaptchaService({
    // 手机号码
    required String phone,
    // 验证码
    required String captcha,
  }) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
        path: SignApiKeys.validSignUpPhoneCaptcha,
        query: <String, dynamic>{
          'phone': phone,
          'captcha': captcha,
          'key': _getSignUpPhoneCaptchaKey,
        },
      );
      // 有效判断, 成功与否 data 为空，所以这里使用 success
      if (!_result.success) {
        return DC.error(
          code: _result.resultCode,
          message: _result.message ?? '校验验证码失败',
        );
      }
      _signUpPhoneValidCaptcha = captcha;
      return DC.data(
        data: true,
        code: _result.resultCode,
        message: _result.message,
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'signUpPhoneValidCaptchaService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DC.error(message: '校验验证码失败');
  }

  /// 手机注册
  Future<DC<SignInResponseData>> signUpPhonePasswordService({
    // 手机号码
    required String phone,
    // 密码
    required String password,
  }) async {
    try {
      final _rsaPK = await _appController.computedRSAPublicKeyAsync;
      final _rsaEncryptedSalt16 = await _appController.rsaEncryptedSalt16Async;
      if (_rsaPK == null || _rsaEncryptedSalt16 == null) {
        return DC.error(message: '获取加密信息失败');
      }
      final _encryptedPassword = _rsaPK.encrypt(password);
      final _result = await ApiClient().postResult<SignInResponseData>(
        path: SignApiKeys.signUpPhonePassword,
        query: <String, dynamic>{
          'phone': phone,
          'password': _encryptedPassword,
          'captcha': _signUpPhoneValidCaptcha,
          'validCaptcha': false,
          'key': _rsaEncryptedSalt16,
        },
      );
      // 有效判断
      if (_result.isDataValid &&
          _result.data!.id != null &&
          _result.data!.salt != null &&
          _result.data!.principal != null) {
        return DC.data(
          data: _result.data!,
          code: _result.resultCode,
          message: _result.message,
        );
      }
      return DC.error(
        code: _result.resultCode,
        message: _result.message ?? '注册失败',
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'signUpPhonePasswordService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DC.error(message: '注册失败');
  }
}
