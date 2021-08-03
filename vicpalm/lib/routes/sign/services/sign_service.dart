import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:crypton/crypton.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:weclubbing_design/widgets/loading/loading.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';

import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/repositories/sign_repository.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 数据层服务
mixin SignService {
  /// app控制器
  final _appController = Get.find<AppController>();

  /// 请求
  final _signRepository = SignRepository();

  /// 登录数据
  SignInResponseData get signInData => _signInData.value;
  final _signInData = (const ApiClientResult<SignInResponseData>()
              .dataFromCache(cacheKey: SignCacheKeys.signInCacheKey) ??
          SignInResponseData())
      .obs;

  /// 是否登录
  bool get isSignIn {
    return signInData.id != null;
  }

  /// 登录数据解密后得到salt
  String? get decryptedSalt {
    if (signInData.salt == null) {
      return null;
    }
    final _encryptor = _appController.salt16Encryptor;
    final _encrypted = encrypt.Encrypted.fromBase64(signInData.salt!);
    String? _salt;
    try {
      final _iv = encrypt.IV.fromUtf8(_appController.salt16);
      _salt = _encryptor.decrypt(_encrypted, iv: _iv);
    } catch (error, stackTrace) {
      Logger().debug(
        'decryptedSalt',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _salt;
  }

  /// 暂存openId
  String openId = "";

  /// 暂存unionId
  String unionId = "";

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

  /// 退出登录
  Future<void> signOut() async {
    // 删除登录数据
    deleteSignInData();
    // 删除缓存的用户详情
    Get.find<UserController>().deleteCachedUserInfo();
  }

  /// 使用账号密码登录
  Future<bool> signInWithUsernameAndPassword(
      // 用户名
      String username,
      // 密码
      String password,
      // 登录方式(mobile)
      {String loginType = 'mobile'}) async {
    // 获取RSAPublicKey实例以加密密码
    final RSAPublicKey? rsaPK = _appController.computedRSAPublicKey;
    if (rsaPK == null) {
      Logger().debug('signInWithUsernameAndPassword no rsaPK');
      return false;
    }
    // 加密16位字符串以解密salt
    final _key = rsaPK.encrypt(_appController.salt16);
    // rsa加密
    final _password = rsaPK.encrypt(password);
    try {
      // 登录请求
      final cancel = DSToast.show(type: DSToastType.loading, text: '登陆中');

      final _data = await _signRepository.signIn(
        username,
        _password,
        loginType,
        _key,
      );

      await cancel();
      // 有效判断
      if (_data.isDataValid &&
          _data.data!.id != null &&
          _data.data!.salt != null &&
          _data.data!.principal != null) {
        if (!Get.isRegistered<UserController>()) {
          Logger().debug('signInWithUsernameAndPassword find UserController');
          return false;
        }

        // 更新
        _signInData(_data.data);
        // 获取用户详情
        final _result =
            await Get.find<UserController>().getUserInfoById(_data.data!.id!);
        // 获取详情失败，登录失败
        if (_result == null) {
          Logger().debug('signInWithUsernameAndPassword getUserInfoById');
          // 重置
          _signInData(SignInResponseData());
          return false;
        }
        // 缓存
        _data.toCache(cacheKey: SignCacheKeys.signInCacheKey);
        DSToast.show(text: '登录成功');
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'signInWithUsernameAndPassword',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取openId
  Future<bool> getOpenIdWithCode(
      // 微信appid
      String code) async {
    // 获取RSAPublicKey实例以加密密码
    // rsa加密
    try {
      // 微信登录请求
      final cancel = DSToast.show(type: DSToastType.loading, text: '登陆中');

      final _openData = await _signRepository.getOpenId(code);
      // 有效判断
      if (_openData.isDataValid &&
          _openData.data!.openid != null &&
          _openData.data!.unionid != null) {
        if (!Get.isRegistered<UserController>()) {
          Logger().debug('getOpenIdWithCode find UserController');
          await cancel();
          return false;
        }
        //保存获取的openId和unionId 给后面绑定手机用
        openId = _openData.data!.openid!;
        unionId = _openData.data!.unionid!;

        // 微信登录
        signInWithWechat(_openData.data!.openid!, _openData.data!.unionid!, '');

        await cancel();
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getOpenIdWithCode',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 微信登录
  Future<bool> signInWithWechat(
      // 获取的openid
      String openId,
      // 唯一id
      String unionId,
      // 手机号码
      String phone,
      // 微信appid
      {String appId = AppConfig.wxAppId}) async {
    // 获取RSAPublicKey实例以加密密码
    final RSAPublicKey? rsaPK = _appController.computedRSAPublicKey;
    if (rsaPK == null) {
      Logger().debug('signInWithWechat no rsaPK');
      return false;
    }
    // 加密16位字符串以解密salt
    final _key = rsaPK.encrypt(_appController.salt16);
    // rsa加密
    try {
      // 微信登录请求
      final _data = await _signRepository.signInWechat(
        appId,
        openId,
        unionId,
        phone,
        _key,
      );

      // 判断是否绑定了手机，没有绑定手机不创建新用户, 跳转到绑定手机
      if (_data.resultCode != null && _data.resultCode == 'user_not_find') {
        Logger().debug('signInWithWechat no user');
        // 跳转到绑定手机页面
        Get.toNamed<dynamic>(SignPageKeys.signInBindingPhone);
        return false;
      }

      // 有效判断
      if (_data.isDataValid &&
          _data.data!.id != null &&
          _data.data!.salt != null &&
          _data.data!.principal != null) {
        if (!Get.isRegistered<UserController>()) {
          Logger().debug('signInWithWechat find UserController');
          return false;
        }

        // 更新
        _signInData(_data.data);
        // 获取用户详情
        final _result =
            await Get.find<UserController>().getUserInfoById(_data.data!.id!);
        // 获取详情失败，登录失败
        if (_result == null) {
          Logger().debug('signInWithUsernameAndPassword getUserInfoById');
          // 重置
          _signInData(SignInResponseData());
          return false;
        }
        // 缓存
        _data.toCache(cacheKey: SignCacheKeys.signInCacheKey);

        DSToast.show(text: '登录成功');

        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'signInWithUsernameAndPassword',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 提交手机绑定
  Future<bool> signBindingPhoneWithCode(
    String phone,
    // 手机验证码
    String code,
  ) async {
    // 获取RSAPublicKey实例以加密密码
    // rsa加密
    try {
      final cancel = DSToast.show(type: DSToastType.loading, text: '加载中');
      // 提交绑定手机
      final _data =
          await _signRepository.signBindingPhone(phone, code, randomKey4);

      // 有效判断
      if (_data.result) {
        if (!Get.isRegistered<UserController>()) {
          Logger().debug('getOpenIdWithCode find UserController');
          await cancel();
          return false;
        }
        // 微信登录
        signInWithWechat(openId, unionId, phone);
        await cancel();
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getOpenIdWithCode',
        error: error,
        stackTrace: stackTrace,
      );
    }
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
    // 获取RSAPublicKey实例以加密密码
    // rsa加密
    try {
      // 获取RSAPublicKey实例以加密密码
      final RSAPublicKey? rsaPK = _appController.computedRSAPublicKey;
      if (rsaPK == null) {
        Logger().debug('signInWithUsernameAndPassword no rsaPK');
        return false;
      }
      // 加密16位字符串以解密salt
      final _key16 = _appController.salt16;

      // 加密16位字符串以加解密
      final encryptor = _appController.salt16Encryptor;

      final _key = rsaPK.encrypt(_key16);

      final _eUrl =
          encryptor.encrypt(url, iv: encrypt.IV.fromUtf8(_key16)).base64;

      // 获取检验
      final cancel = DSToast.show(type: DSToastType.loading, text: '正在获取');

      final _data = await _signRepository.captchaClient(_eUrl, _key);
      // 有效判断
      if (_data.isDataValid && _data.data != null && _data.result == true) {
        if (!Get.isRegistered<UserController>()) {
          Logger().debug('getOpenIdWithCode find UserController');
          await cancel();
          return false;
        }

        // 解密
        final _d = _data.data as String;
        final encrypted = encrypt.Encrypted.fromBase64(_d);
        final _keyBack = encryptor.decrypt(
          encrypted,
          iv: encrypt.IV.fromUtf8(_key16),
        );
        // 请求
        randomKey4 = key4;
        getCaptchaCode(phone, _keyBack, key4);
        await cancel();
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCaptchaClient',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取绑定手机
  Future<bool> getCaptchaCode(
      // 手机号码
      String phone,
      // 获取验证码之前要校验返回的值 captcha
      String captcha,
      // 16位随机数
      String key) async {
    // 获取RSAPublicKey实例以加密密码
    // rsa加密
    try {
      // 获取检验
      final _data = await _signRepository.getCaptchaCode(phone, captcha, key);
      // 有效判断
      if (_data.isDataValid && _data.result == true) {
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCaptchaCode',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取手机注册验证码
  Future<bool> getRegisterCaptchaClient(
    String phone,
    // 获取验证码的url
    String url,
    // 4位随机数
    String key4,
  ) async {
    // 获取RSAPublicKey实例以加密密码
    // rsa加密
    try {
      // 获取RSAPublicKey实例以加密密码
      final RSAPublicKey? rsaPK = _appController.computedRSAPublicKey;
      if (rsaPK == null) {
        Logger().debug('signInWithUsernameAndPassword no rsaPK');
        return false;
      }
      // 加密16位字符串以解密salt
      final _key16 = _appController.salt16;

      // 加密16位字符串以加解密
      final encryptor = _appController.salt16Encryptor;

      final _key = rsaPK.encrypt(_key16);

      final _eUrl =
          encryptor.encrypt(url, iv: encrypt.IV.fromUtf8(_key16)).base64;
      final cancel = DSToast.show(type: DSToastType.loading, text: '正在获取');
      // 获取检验
      final _data = await _signRepository.captchaClient(_eUrl, _key);
      // 有效判断
      if (_data.isDataValid && _data.data != null && _data.result == true) {
        if (!Get.isRegistered<UserController>()) {
          Logger().debug('getOpenIdWithCode find UserController');
          await cancel();
          return false;
        }

        // 解密
        final _d = _data.data as String;
        final encrypted = encrypt.Encrypted.fromBase64(_d);
        final _keyBack = encryptor.decrypt(
          encrypted,
          iv: encrypt.IV.fromUtf8(_key16),
        );
        // 请求
        randomKey4 = key4;
        registerPhone = phone;
        getPhoneRegisterCaptchaCode(phone, _keyBack, key4);
        await cancel();
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCaptchaClient',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取注册验证码
  Future<bool> getPhoneRegisterCaptchaCode(
      // 手机号码
      String phone,
      // 获取验证码之前要校验返回的值 captcha
      String captcha,
      // 4位随机数
      String key) async {
    // 获取RSAPublicKey实例以加密密码
    // rsa加密
    try {
      // 获取检验
      final _data =
          await _signRepository.getPhoneCaptchaCode(phone, captcha, key);
      DSToast.show(text: _data.message);
      // 有效判断
      if (_data.isDataValid && _data.result == true) {
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCaptchaCode',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取校验注册验证码
  Future<bool> getRegisterValidCaptcha(
      // 手机号码
      String phone,
      // 获取验证码之前要校验返回的值 captcha
      String captcha) async {
    // 获取RSAPublicKey实例以加密密码
    // rsa加密
    try {
      // 获取检验
      final key = randomKey4;
      final cancel = DSToast.show(type: DSToastType.loading, text: '加载中');

      final _data = await _signRepository.validCaptchaCode(phone, captcha, key);
      await cancel();
      DSToast.show(text: _data.message);
      // 有效判断
      if (_data.result) {
        registerCaptcha = captcha;
        _registerOrPassword.value = true;
        return true;
      } else {
        _registerOrPassword.value = false;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCaptchaCode',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 手机注册
  Future<bool> registerPassword(
    // 手机号码
    String password,
  ) async {
    // 获取RSAPublicKey实例以加密密码
    // rsa加密
    try {
      // 获取检验
      final phone = registerPhone;
      final captcha = registerCaptcha;

      // 获取RSAPublicKey实例以加密密码
      final RSAPublicKey? rsaPK = _appController.computedRSAPublicKey;
      if (rsaPK == null) {
        Logger().debug('signInWithUsernameAndPassword no rsaPK');
        return false;
      }

      // 加密16位字符串以解密salt
      final _key = rsaPK.encrypt(_appController.salt16);
      // rsa加密
      final _password = rsaPK.encrypt(password);
      final cancel = DSToast.show(type: DSToastType.loading, text: '正在提交');

      final _data = await _signRepository.register(
          phone, captcha, false, _key, _password);
      await cancel();
      // 有效判断
      if (_data.isDataValid &&
          _data.data!.id != null &&
          _data.data!.salt != null &&
          _data.data!.principal != null) {
        if (!Get.isRegistered<UserController>()) {
          Logger().debug('signInWithWechat find UserController');
          return false;
        }
        DSToast.show(text: '注册成功');
        // 更新
        _signInData(_data.data);

        // 获取用户详情
        final _result =
            await Get.find<UserController>().getUserInfoById(_data.data!.id!);
        // 获取详情失败，登录失败
        if (_result == null) {
          Logger().debug('signInWithUsernameAndPassword getUserInfoById');
          // 重置
          _signInData(SignInResponseData());
          return false;
        }
        // 缓存
        _data.toCache(cacheKey: SignCacheKeys.signInCacheKey);
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCaptchaCode',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 删除缓存登录信息
  void deleteSignInData() {
    // 更新
    _signInData(SignInResponseData());
    // 删除缓存
    SignCacheKeys.signInCacheKey.cacheKeyRemoveCache;
  }
}
