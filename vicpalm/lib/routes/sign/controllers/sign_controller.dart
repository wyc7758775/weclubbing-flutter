import 'package:aliyun_push/aliyun_push.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/pages/search.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/im_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/utils/mixin.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/tooltip/models/tooltip_controller.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/foundation.dart';
import 'package:fluwx/fluwx.dart' as fluwx;
import 'package:random_string/random_string.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 控制器
class SignController extends GetxController with SignService, SignMixinUtil {
  /// 构造
  SignController();

  /// app控制器
  final _appController = Get.find<AppController>();

  /// 微信 open id
  String _wechatOpenId = '';

  /// 微信 union id
  String _wechatUnionId = '';

  /// 是否登录监听器
  final signInNotifier = ValueNotifier<bool>(false);

  /// 登录数据
  Rx<SignInResponseData> get signInDataObxValue => _signInData;

  /// 登录数据
  SignInResponseData get signInData => _signInData.value;
  final _signInData = (const ApiClientResult<SignInResponseData>()
              .dataFromCache(cacheKey: SignCacheKeys.signInCacheKey) ??
          SignInResponseData())
      .obs;

  /// 用户id
  String? get userId => _signInData.value.id;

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
      _salt =
          _encryptor.decrypt(_encrypted, iv: _appController.salt16EncryptIV);
    } catch (error, stackTrace) {
      Logger().debug(
        'decryptedSalt',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _salt;
  }

  /// 协议提示控制器
  final agreementTooltipController = DSTooltipController();

  /// 是否同意协议
  bool get isCheckAgreement => _isCheckAgreement.value;
  final _isCheckAgreement = false.obs;

  /// 设置是否同意协议
  set isCheckAgreement(bool value) => _isCheckAgreement(value);

  /// 登录手机号
  String get signInPhone => _signInPhone.value;
  final _signInPhone = ''.obs;

  /// 设置登录手机号
  set signInPhone(String value) => _signInPhone(value);

  /// 登录密码
  String get signInPassword => _signInPassword.value;
  final _signInPassword = ''.obs;

  /// 设置登录密码
  set signInPassword(String value) => _signInPassword(value);

  /// 登录密码是否显示
  bool get signInPasswordVisible => _signInPasswordVisible.value;
  final _signInPasswordVisible = false.obs;

  /// 设置登录密码是否显示
  set signInPasswordVisible(bool value) => _signInPasswordVisible(value);

  /// 微信登录验证字段
  String _sendWeChatAuthState = randomNumeric(6);

  /// 初始化
  Future<void> init() async {
    // 微信监听回调
    fluwx.weChatResponseEventHandler.listen((res) {
      if (res is fluwx.WeChatAuthResponse &&
          res.state == _sendWeChatAuthState) {
        _signInWechatEvent(res);
      }
    });
    signInNotifier.value = isSignIn;
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 检查是否已同意协议
  bool checkAgreement() {
    if (!isCheckAgreement) {
      agreementTooltipController.showTooltip();
    }
    return isCheckAgreement;
  }

  /// 登录逻辑
  Future<bool> signInPhonePassword() async {
    if (!checkAgreement()) {
      return false;
    }
    if (!checkPhone(signInPhone)) {
      return false;
    }
    if (!checkPassword(signInPassword)) {
      return false;
    }
    // 获取RSAPublicKey实例以加密密码
    final rsaPK = await _appController.computedRSAPublicKeyAsync;
    if (rsaPK == null || _appController.rsaEncryptedSalt16 == null) {
      DSToast.show(text: '获取加密信息失败');
      return false;
    }
    // 登录请求
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '正在登陆');
    try {
      final _result = await signInUsernamePasswordService(
        username: signInPhone,
        password: rsaPK.encrypt(signInPassword),
        encryptedSalt16: _appController.rsaEncryptedSalt16!,
      );
      // 有效判断
      if (!_result.isValid) {
        await _toastCancel();
        DSToast.show(text: _result.result?.message ?? '登录失败');
        return false;
      }
      // 更新
      _signInData(_result.result!.data!);
      final _signInSuccess =
          await _signInSuccessHandle(userId: _result.result!.data!.id!);
      await _toastCancel();
      // 获取详情失败，登录失败
      if (!_signInSuccess) {
        // 重置
        _signInData(SignInResponseData());
        DSToast.show(text: '获取用户信息失败');
        return false;
      }
      // 缓存
      ApiClientResult<SignInResponseData>(data: _result.result!.data)
          .toCache(cacheKey: SignCacheKeys.signInCacheKey);
      backToSignInPrevRoute();
      _signInSuccessCallback();
      return true;
    } catch (error, stackTrace) {
      Logger().debug(
        'signInPhonePassword',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _toastCancel();
    DSToast.show(text: '登录失败');
    return false;
  }

  /// 微信登录
  Future<void> signInWechat() async {
    if (!checkAgreement()) {
      return;
    }
    // 先判断是否安装了微信
    final _isWeChatInstalled = await fluwx.isWeChatInstalled;
    _sendWeChatAuthState = randomNumeric(6);
    // 如果安装了就调用登录
    if (_isWeChatInstalled) {
      try {
        final _result = await fluwx.sendWeChatAuth(
          scope: 'snsapi_userinfo',
          state: _sendWeChatAuthState,
        );
        // 打开成功返回
        if (_result) {
          return;
        }
        // TODO 打开失败

      } catch (error, stackTrace) {
        Logger().debug(
          'signInWechat sendWeChatAuth',
          error: error,
          stackTrace: stackTrace,
        );
      }
      DSToast.show(text: '微信登录失败');
      return;
    } else {
      Logger().debug('wechat is not installed');
      // 提示未安装微信
    }
  }

  /// 微信登录同意事件回调
  Future<void> _signInWechatEvent(fluwx.WeChatAuthResponse res) async {
    if (!res.isSuccessful || res.code == null) {
      DSToast.show(text: res.errStr ?? '微信账号无效');
      return;
    }
    if (_appController.rsaEncryptedSalt16 == null) {
      DSToast.show(text: '获取加密信息失败');
      return;
    }
    final _toastCancel = DSToast.show(type: DSToastType.loading);
    try {
      // 获取微信openId
      final _result = await getWechatOpenIdService(code: res.code!);
      // 有效判断
      if (!_result.isValid) {
        await _toastCancel();
        DSToast.show(text: _result.result?.message ?? '获取微信账号失败');
        return;
      }
      await _toastCancel();
      _wechatOpenId = _result.result!.data!.openid!;
      _wechatUnionId = _result.result!.data!.unionid!;
      await commitSignInWechat();
      return;
    } catch (error, stackTrace) {
      Logger().debug(
        'signInWechatEvent',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _toastCancel();
    DSToast.show(text: '微信登录失败');
  }

  /// 提交微信登录
  Future<bool> commitSignInWechat({
    // 绑定的手机
    String? phone,
  }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '微信登录');
    try {
      final _result2 = await signInWechatService(
        openId: _wechatOpenId,
        unionId: _wechatUnionId,
        encryptedSalt16: _appController.rsaEncryptedSalt16!,
        phone: phone, // 绑定手机使用
      );
      // 判断是否绑定了手机，没有绑定手机不创建新用户, 跳转到绑定手机
      if (_result2.result != null &&
          _result2.result!.code != null &&
          _result2.result!.code == 'user_not_find') {
        Get.toNamed<void>(SignPageKeys.signBindPhone);
        DSToast.show(text: '新用户请先绑定手机');
        return false;
      }
      if (!_result2.isValid) {
        DSToast.show(text: _result2.result?.message ?? '微信登录失败');
        _toastCancel();
        return false;
      }
      // 更新
      _signInData(_result2.result!.data!);
      final _signInSuccess =
          await _signInSuccessHandle(userId: _result2.result!.data!.id!);
      // 获取详情失败，登录失败
      if (!_signInSuccess) {
        // 重置
        _signInData(SignInResponseData());
        DSToast.show(text: _result2.result?.message ?? '获取用户信息失败');
        _toastCancel();
        return false;
      }
      // 缓存
      ApiClientResult<SignInResponseData>(data: _result2.result!.data)
          .toCache(cacheKey: SignCacheKeys.signInCacheKey);
      backToSignInPrevRoute();
      _signInSuccessCallback();
      _toastCancel();
      return true;
    } catch (error, stackTrace) {
      Logger().debug(
        'commitSignInWechat',
        error: error,
        stackTrace: stackTrace,
      );
    }
    DSToast.show(text: '微信登录失败');
    _toastCancel();
    return false;
  }

  /// 退出登录
  Future<void> signOut() async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '退出登录');
    // 删除登录数据
    _signInData(SignInResponseData());
    // 删除缓存
    SignCacheKeys.signInCacheKey.cacheKeyRemoveCache;
    // 删除缓存的用户详情
    Get.find<UserController>().deleteCachedUserInfo();
    await Future<void>.delayed(const Duration(seconds: 1));
    await _toastCancel();
    await _signOutCallback();
    backToHomeRoute();
  }

  /// 登录成功调用，用于获取数据，返回是否成功
  Future<bool> _signInSuccessHandle({
    required String userId,
  }) async {
    // 获取用户详情
    final _result = await Get.find<UserController>().getUserInfo();
    // final _result2 = await Get.find<UserController>().getMerchantInfoService();
    return _result != null; // && _result2 != null;
  }

  /// 登录成功调用，用于清理临时数据
  Future<void> _signInSuccessCallback() async {
    AliyunPushClient().bindAccount(userId!);
    _wechatOpenId = '';
    _wechatUnionId = '';
    _isCheckAgreement(false);
    _signInPhone('');
    _signInPassword('');
    _signInPasswordVisible(false);
    // 初始化im
    Get.find<IMController>().init();
    signInNotifier.value = true;
    // 登录时异步请求相关数据
    Get.find<UserController>().fetchWhenSignInSync();
  }

  /// 退出登录调用，用于清理临时数据
  Future<void> _signOutCallback() async {
    AliyunPushClient().unbindAccount();
    // 退出im
    Get.find<IMController>().signOutEaseMod();
    // 清除用户数据
    Get.find<UserController>().clearWhenSignOut();
    // 退出登录重新加载所有控制器
    Get.reloadAll(); // force: true
    signInNotifier.value = false;
  }

  /// 返回到登录页的上一页
  void backToSignInPrevRoute() {
    bool isSignInRoute = false;
    Get.until((route) {
      if (isSignInRoute) {
        return true;
      }
      isSignInRoute = Get.currentRoute == SignPageKeys.signIn;
      return false;
    });
  }

  /// 返回到首页
  void backToHomeRoute() {
    Get.until((route) {
      return Get.currentRoute == HomePageKeys.home;
    });
  }
}
