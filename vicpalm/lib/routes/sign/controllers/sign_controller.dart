import 'dart:convert';

import 'package:crypton/crypton.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

import 'package:com_weclubbing_vicpalm/commons/dc/dc.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/storage/storage.dart';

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

  /// 请求
  final _signRepository = SignRepository();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    getSignInDataFromCache();
  }

  /// app控制器
  final _appController = Get.find<AppController>();

  /// 登录数据
  final signInData = SignInModel().obs;

  /// 是否登录
  bool get isSignIn {
    return signInData.value != null && signInData.value.id != null;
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
      iv: encrypt.IV.fromUtf8(_appController.salt16.value),
    );
  }

  /// 登录
  Future<DC<Exception, SignInModel>> signIn(SignInRequestModel params) async {
    /// 获取RSAPublicKey实例以加密密码
    final RSAPublicKey? rsaPK = _appController.computedRSAPublicKey;

    if (rsaPK == null) {
      return DC.error(Exception('rsaPK'));
    }

    /// 请求参数
    params.key = rsaPK.encrypt(
      _appController.salt16.value,
    ); // 加密16位字符串以解密salt
    params.password = rsaPK.encrypt(params.password); // rsa加密

    /// 登录
    final _data = await _signRepository.signIn(
      params.username,
      params.password,
      params.loginType,
      params.key,
    );

    /// 有效判断
    if (_data.result &&
        _data.data != null &&
        _data.data!.id != null &&
        _data.data!.salt != null &&
        _data.data!.principal != null) {
      /// 更新
      signInData(_data.data);

      /// 缓存
      cacheSignInData(_data);

      /// 获取用户详情

      /// 用户控制器
      final info = await Get.find<UserController>().getUserInfoById(
        UserInfoRequestModel(_data.data!.id),
      );

      info.pick(
        onError: (e) {},
        onData: (d) {},
      );

      /// 返回
      return DC.data(_data.data!);
    }

    /// TODO 出错提示

    /// 返回错误
    return DC.error(Exception('_data.message'));
  }

  /// 注销
  Future<void> signOut() async {
    /// 删除
    deleteSignInData();

    /// 删除缓存的用户详情
    Get.find<UserController>().deleteCachedUserInfo();
  }

  /// 获取缓存的登录信息
  Future<SignInModel?> getSignInDataFromCache() async {
    try {
      /// 从缓存获取
      final jsonString =
          await Storage().getString(SignCacheKeys.signInCacheKey);
      SignInResponseModel? _data;

      /// 序列化
      if (jsonString != null) {
        _data = SignInResponseModel.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }

      /// 有效判断
      if (_data != null && _data.data != null) {
        /// 更新
        signInData(_data.data);

        /// 返回
        return _data.data;
      }
    } on Exception {
      ///
    }
    return null;
  }

  /// 缓存登录信息
  Future<bool> cacheSignInData(
    SignInResponseModel data,
  ) async {
    try {
      /// 缓存
      return Storage().setString(
        SignCacheKeys.signInCacheKey,
        json.encode(data.toJson()),
      );
    } on Exception {
      ///
    }
    return false;
  }

  /// 删除缓存登录信息
  Future<bool> deleteSignInData() async {
    /// 更新
    signInData(SignInModel());

    try {
      /// 删除缓存
      return await Storage().remove(SignCacheKeys.signInCacheKey);
    } on Exception {
      ///
    }
    return false;
  }
}
