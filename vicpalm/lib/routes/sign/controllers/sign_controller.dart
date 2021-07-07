import 'dart:convert';

import 'package:crypton/crypton.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:weclubbing_storage/weclubbing_storage.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';

import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_request_model.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_response_model.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/repositories/sign_repository.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_request_model.dart';

/// 控制器
class SignController extends GetxController {
  /// 构造
  SignController();

  /// app控制器
  final _appController = Get.find<AppController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 请求
  final _signRepository = SignRepository();

  /// 初始化
  void init() {
    getSignInDataFromCache();
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 业务逻辑 start ------------------------------------------------------------

  /// 登录逻辑
  Future<void> signIn() async {}

  /// 退出登录逻辑
  Future<void> signOut() async {
    /// 删除
    deleteSignInData();

    /// 删除缓存的用户详情
    Get.find<UserController>().deleteCachedUserInfo();
  }

  /// 业务逻辑 end --------------------------------------------------------------

  /// 以下为数据层驱动，请勿修改 ----------------------------------------------------

  /// 登录数据
  final signInData = SignInModel().obs;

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

  /// 使用账号密码登录
  Future<bool> signInWithUsernameAndPassword(SignInRequestModel params) async {
    // 获取RSAPublicKey实例以加密密码
    final RSAPublicKey? rsaPK = _appController.computedRSAPublicKey;
    if (rsaPK == null) {
      return false;
    }
    // 加密16位字符串以解密salt
    params.key = rsaPK.encrypt(_appController.salt16);
    // rsa加密
    params.password = rsaPK.encrypt(params.password);
    try {
      // 登录请求
      final _data = await _signRepository.signIn(
        params.username,
        params.password,
        params.loginType,
        params.key,
      );
      // 有效判断
      if (_data.result &&
          _data.data != null &&
          _data.data!.id != null &&
          _data.data!.salt != null &&
          _data.data!.principal != null) {
        // 获取用户详情
        final _result = await _userController
            .getUserInfoById(UserInfoRequestModel(_data.data!.id));
        // 获取详情失败，登录失败
        if (_result == null) {
          return false;
        }
        // 更新
        signInData(_data.data);
        // 缓存
        cacheSignInData(_data);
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
  SignInModel? getSignInDataFromCache() {
    try {
      // 从缓存获取
      final jsonString = MMKVStorage().getString(SignCacheKeys.signInCacheKey);
      SignInResponseModel? _data;
      // 序列化
      if (jsonString != null) {
        _data = SignInResponseModel.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
      // 有效判断
      if (_data != null && _data.data != null) {
        // 更新
        signInData(_data.data);
        return _data.data;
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
    SignInResponseModel data,
  ) {
    return MMKVStorage().setString(
      SignCacheKeys.signInCacheKey,
      json.encode(data.toJson()),
    );
  }

  /// 删除缓存登录信息
  bool deleteSignInData() {
    // 更新
    signInData(SignInModel());
    // 删除缓存
    MMKVStorage().removeValue(SignCacheKeys.signInCacheKey);
    return true;
  }
}
