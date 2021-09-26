import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/repositories/sign_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:crypton/crypton.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 数据层服务
mixin SignService {
  /// app控制器
  final _appController = Get.find<AppController>();

  /// 请求
  final _signRepository = SignRepository();

  /// 统一的四位随机数
  String randomKey4 = '';

  /// 提交手机绑定
  Future<bool> signBindPhoneWithCode(
    String phone,
    // 手机验证码
    String code,
  ) async {
    // try {
    //   // 提交绑定手机
    //   final _data =
    //       await _signRepository.signBindPhone(phone, code, randomKey4);
    //   // 有效判断
    //   if (_data.result) {
    //     return true;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getOpenIdWithCode',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }
    return false;
  }

  /// 获取手机验证码
  Future<bool> getCaptchaClient(
    String phone,
    // 获取验证码的url
    String url,
    // 4位随机数
    String key4,
  ) async {
    // try {
    //   // 获取RSAPublicKey实例以加密密码
    //   final RSAPublicKey? rsaPK = _appController.computedRSAPublicKey;
    //   if (rsaPK == null) {
    //     Logger().debug('signInWithUsernameAndPassword no rsaPK');
    //     return false;
    //   }
    //   // 加密16位字符串以解密salt
    //   final _key16 = _appController.salt16;
    //   // 加密16位字符串以加解密
    //   final encryptor = _appController.salt16Encryptor;
    //   final _key = rsaPK.encrypt(_key16);
    //   final _eUrl =
    //       encryptor.encrypt(url, iv: encrypt.IV.fromUtf8(_key16)).base64;
    //   // 获取手机验证码请求
    //   final _data = await _signRepository.captchaClient(_eUrl, _key);
    //   // 有效判断
    //   if (_data.isDataValid && _data.data != null && _data.result == true) {
    //     // 解密
    //     final _d = _data.data as String;
    //     final encrypted = encrypt.Encrypted.fromBase64(_d);
    //     final _keyBack = encryptor.decrypt(
    //       encrypted,
    //       iv: encrypt.IV.fromUtf8(_key16),
    //     );
    //     // 请求
    //     randomKey4 = key4;
    //     await getCaptchaCode(phone, _keyBack, key4);
    //     return true;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getCaptchaClient',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }
    return false;
  }

  /// 获取手机验证码
  Future<bool> getCaptchaCode(
    // 手机号码
    String phone,
    // 获取验证码之前要校验返回的值 captcha
    String captcha,
    // 16位随机数
    String key,
  ) async {
    // try {
    //   // 获取手机验证码请求
    //   final _data = await _signRepository.getCaptchaCode(phone, captcha, key);
    //   // 有效判断
    //   if (_data.isDataValid && _data.result == true) {
    //     return true;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getCaptchaCode',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }
    return false;
  }
}
