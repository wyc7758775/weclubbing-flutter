import 'dart:convert';

import 'package:crypton/crypton.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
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

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 请求
  final _signRepository = SignRepository();

  /// 登录数据
  final signInData = SignInResponseData().obs;

  /// 是否登录
  bool get isSignIn {
    return signInData.value.id != null;
  }

  /// 登录数据解密后得到salt
  String? get decryptedSalt {
    if (signInData.value.salt == null) {
      return null;
    }
    final encryptor = _appController.salt16Encryptor;
    final encrypted = encrypt.Encrypted.fromBase64(signInData.value.salt!);
    return encryptor.decrypt(
      encrypted,
      iv: encrypt.IV.fromUtf8(_appController.salt16),
    );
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
      final _data = await _signRepository.signIn(
        username,
        _password,
        loginType,
        _key,
      );
      // 有效判断
      if (_data.isDataValid &&
          _data.data!.id != null &&
          _data.data!.salt != null &&
          _data.data!.principal != null) {
        // 更新
        signInData(_data.data);
        // 获取用户详情
        final _result = await _userController.getUserInfoById(_data.data!.id!);
        // 获取详情失败，登录失败
        if (_result == null) {
          /// 重置
          signInData(SignInResponseData());
          return false;
        }
        // 缓存
        cacheSignInData(_data.data!);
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

  /// 获取缓存的登录信息
  SignInResponseData? getSignInDataFromCache() {
    try {
      // 从缓存获取
      final jsonString = MMKVStorage().getString(SignCacheKeys.signInCacheKey);
      SignInResponseData? _data;
      // 序列化
      if (jsonString != null) {
        _data = SignInResponseData().fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
      // 有效判断
      if (_data != null && _data.id != null) {
        // 更新
        signInData(_data);
        return _data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getSignInDataFromCache',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 缓存登录信息
  bool cacheSignInData(
    SignInResponseData data,
  ) {
    try {
      return MMKVStorage().setString(
        SignCacheKeys.signInCacheKey,
        json.encode(data.toJson()),
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'cacheSignInData',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 删除缓存登录信息
  bool deleteSignInData() {
    try {
      // 更新
      signInData(SignInResponseData());
      // 删除缓存
      MMKVStorage().removeValue(SignCacheKeys.signInCacheKey);
      return true;
    } catch (error, stackTrace) {
      Logger().debug(
        'deleteSignInData',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
}
