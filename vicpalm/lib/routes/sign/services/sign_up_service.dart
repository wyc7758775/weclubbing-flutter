import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/repositories/sign_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:crypton/crypton.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

/// 数据层服务
mixin SignUpService {
  /// app控制器
  final _appController = Get.find<AppController>();

  /// 请求
  final _signRepository = SignRepository();

  /// 统一的四位随机数
  String randomKey4 = '';

  /// 手机注册号码
  String registerPhone = '';

  /// 手机注册验证码
  String registerCaptcha = '';

  /// 手机注册的时候是否展示确认，或者输入密码
  final _registerOrPassword = false.obs;

  ///
  bool get registerOrPassword => _registerOrPassword.value;

  /// 赋值
  set registerOrPassword(bool value) {
    _registerOrPassword(value);
  }

  /// 获取手机注册验证码
  Future<bool> getRegisterCaptchaClient(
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
    //     Logger().debug('getRegisterCaptchaClient no rsaPK');
    //     return false;
    //   }
    //   // 加密16位字符串以解密salt
    //   final _key16 = _appController.salt16;
    //   // 加密16位字符串以加解密
    //   final encryptor = _appController.salt16Encryptor;
    //   final _key = rsaPK.encrypt(_key16);
    //   final _eUrl =
    //       encryptor.encrypt(url, iv: encrypt.IV.fromUtf8(_key16)).base64;
    //   // 获取手机验证码
    //   final _data = await _signRepository.captchaClient(_eUrl, _key);
    //   // 有效判断
    //   if (_data.isDataValid) {
    //     // 解密
    //     final _d = _data.data as String;
    //     final encrypted = encrypt.Encrypted.fromBase64(_d);
    //     final _keyBack = encryptor.decrypt(
    //       encrypted,
    //       iv: encrypt.IV.fromUtf8(_key16),
    //     );
    //     // 请求
    //     randomKey4 = key4;
    //     registerPhone = phone;
    //     await getPhoneRegisterCaptchaCode(phone, _keyBack, key4);
    //     return true;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getRegisterCaptchaClient',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }
    return false;
  }

  /// 获取注册验证码
  Future<bool> getPhoneRegisterCaptchaCode(
    // 手机号码
    String phone,
    // 获取验证码之前要校验返回的值 captcha
    String captcha,
    // 4位随机数
    String key,
  ) async {
    // try {
    //   // 获取注册验证码请求
    //   final _data =
    //       await _signRepository.getPhoneCaptchaCode(phone, captcha, key);
    //   // 有效判断
    //   if (_data.isDataValid) {
    //     return true;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getPhoneRegisterCaptchaCode',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }
    return false;
  }

  /// 获取校验注册验证码
  Future<bool> getRegisterValidCaptcha(
    // 手机号码
    String phone,
    // 获取验证码之前要校验返回的值 captcha
    String captcha,
  ) async {
    // try {
    //   // 获取检验
    //   final key = randomKey4;
    //   final _data = await _signRepository.validCaptchaCode(phone, captcha, key);
    //   // 有效判断
    //   if (_data.result) {
    //     registerCaptcha = captcha;
    //     _registerOrPassword.value = true;
    //     return true;
    //   } else {
    //     _registerOrPassword.value = false;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getRegisterValidCaptcha',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }
    return false;
  }

  /// 手机注册
  Future<bool> registerPassword(
    // 手机号码
    String password,
  ) async {
    // try {
    //   final phone = registerPhone;
    //   final captcha = registerCaptcha;
    //   // 获取RSAPublicKey实例以加密密码
    //   final RSAPublicKey? rsaPK = _appController.computedRSAPublicKey;
    //   if (rsaPK == null) {
    //     Logger().debug('registerPassword no rsaPK');
    //     return false;
    //   }
    //   // 加密16位字符串以解密salt
    //   final _key = rsaPK.encrypt(_appController.salt16);
    //   // rsa加密
    //   final _password = rsaPK.encrypt(password);
    //   final _data = await _signRepository.register(
    //       phone, captcha, false, _key, _password);
    //   // 有效判断
    //   if (_data.isDataValid &&
    //       _data.data!.id != null &&
    //       _data.data!.salt != null &&
    //       _data.data!.principal != null) {
    //     if (!Get.isRegistered<UserController>()) {
    //       Logger().debug('registerPassword find UserController');
    //       return false;
    //     }
    //     // 更新
    //     // _signInData(_data.data);
    //     // 获取用户详情
    //     final _result =
    //         await Get.find<UserController>().getUserInfoById(_data.data!.id!);
    //     // 获取详情失败，登录失败
    //     if (_result == null) {
    //       Logger().debug('registerPassword getUserInfoById');
    //       // 重置
    //       // _signInData(SignInResponseData());
    //       return false;
    //     }
    //     // 缓存
    //     _data.toCache(cacheKey: SignCacheKeys.signInCacheKey);
    //     return true;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'registerPassword',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }
    return false;
  }
}
