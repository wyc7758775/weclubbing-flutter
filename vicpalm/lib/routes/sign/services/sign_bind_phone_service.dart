import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/dc/dc.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/api_keys.dart';
import 'package:random_string/random_string.dart';

/// 数据层服务
mixin SignBindPhoneService {
  /// app控制器
  final _appController = Get.find<AppController>();

  /// 统一的四位随机数
  final _getSignBindPhoneCaptchaKey = randomNumeric(4);

  /// 获取绑定手机验证码
  Future<DC<bool>> getSignInWechatBindPhoneCodeService(
      {required String phone}) async {
    final _url = '${Urls.apiUrl}/remote/valid/phone/wechat/captcha/client';
    try {
      if (_appController.rsaEncryptedSalt16 == null) {
        return DC.error(message: '获取加密信息失败');
      }
      // 加密
      final _encryptedUrl = _appController.salt16EncryptorEncrypt(_url);
      // 获取手机验证码秘钥
      final _result = await ApiClient().postResult<String>(
        path: SignApiKeys.getCaptchaSecret,
        query: <String, dynamic>{
          'url': _encryptedUrl,
          'key': _appController.rsaEncryptedSalt16!,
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
      final _result2 = await ApiClient().postResult<dynamic>(
        path: SignApiKeys.getSignInWechatPhoneCaptcha,
        query: <String, dynamic>{
          'phone': phone,
          'captcha': _decryptedSecret,
          'key': _getSignBindPhoneCaptchaKey,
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
        'getSignInWechatBindPhoneCodeService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DC.error(message: '获取验证码失败');
  }

  /// 验证绑定手机验证码
  Future<DC<bool>> validSignInWechatPhoneCaptchaService({
    // 手机号码
    required String phone,
    // 验证码
    required String captcha,
  }) async {
    try {
      final _result = await ApiClient().postResult<String>(
        path: SignApiKeys.getSignInWechatPhoneCaptcha,
        query: <String, dynamic>{
          'phone': phone,
          'captcha': captcha,
          'key': _getSignBindPhoneCaptchaKey,
        },
      );
      // 有效判断, 成功与否 data 为空，所以这里使用 success
      if (_result.success) {
        return DC.data(
          data: true,
          code: _result.resultCode,
          message: _result.message,
        );
      }
      return DC.error(
        code: _result.resultCode,
        message: _result.message ?? '校验失败',
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'validSignInWechatPhoneCaptchaService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DC.error(message: '校验失败');
  }
}
