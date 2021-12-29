import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/api_keys.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

///
mixin CancelMerchantService {
  /// 获取续费资费列表
  /// ly 2021/11/29 19:15
  ///
  /// 参数：
  ///
  /// 结果：
  ///
  /// * [List] - 如果为null则返回空的实体
  ///
  ///
  /// app控制器
  final _appController = Get.find<AppController>();

  ///企业注销
  Future<bool> cancelMerchant() async {
    final _url =
        '${Urls.apiUrl}/remote/biz/user/merchant/checkout/captcha/client';

    try {
      final _rsaEncryptedSalt16 = await _appController.rsaEncryptedSalt16Async;
      if (_rsaEncryptedSalt16 == null) {
        return false;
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
        return false;
      }
      // 解密
      final _secret = _result.data!;
      final _decryptedSecret = _appController.salt16EncryptorDecrypt(_secret);
      // 取消入驻
      final _result2 = await ApiClient().postResult<String>(
        path: SettleInApi.cancelMerchant,
        showLoading: true,
        query: <String, dynamic>{
          'captcha': _decryptedSecret,
        },
      );
      // 有效判断, 成功与否 data 为空，所以这里使用 success
      if (_result2.result) {
        return true;
      }
      return false;
    } catch (error, stackTrace) {
      Logger().debug(
        'cancelMerchant',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  ///企业注销
  Future<bool> cancelConfirm(String captcha) async {
    try {
      // 取消入驻
      final _result2 = await ApiClient().postResult<String>(
        path: SettleInApi.cancelConfirm,
        showLoading: true,
        query: <String, dynamic>{
          'captcha': captcha,
        },
      );
      // 有效判断, 成功与否 data 为空，所以这里使用 success
      if (_result2.result) {
        return true;
      }
      return false;
    } catch (error, stackTrace) {
      Logger().debug(
        'cancelConfirm',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
}
