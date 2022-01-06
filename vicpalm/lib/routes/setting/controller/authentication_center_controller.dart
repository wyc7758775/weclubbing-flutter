import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/setting_get_authentication_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/setting_get_authentication_wechat_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_authentication_center_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/utils/mixin.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:fluwx/fluwx.dart' as fluwx;
import 'package:random_string/random_string.dart';
import 'package:synchronized/synchronized.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 倒计时开始时间
DateTime? _countDownTime;

/// 控制器
class SettingAuthenticationCenterController extends GetxController
    with SettingAuthenticationCenterService, SignMixinUtil {
  /// 构造
  SettingAuthenticationCenterController();

  @override
  void onInit() {
    super.onInit();
    // 微信监听回调
    fluwx.weChatResponseEventHandler.listen((res) {
      if (res is fluwx.WeChatAuthResponse &&
          res.state == _sendWeChatAuthState) {
        _toggleBindWechatEvent(res);
      }
    });
    getAuthenticationInfo();
    if (_countDownTime != null) {
      final _countDownEndTime = _countDownTime!.add(_maxCountDownDuration);
      final _difference = (_countDownEndTime).difference(DateTime.now());
      if (_difference > Duration.zero) {
        _countDownDuration(_difference);
        _isCountDown(true);
      } else {
        _countDownDuration(_maxCountDownDuration);
      }
    }
  }

  /// 用户控制器
  final userController = Get.find<UserController>();

  /// 手机认证信息
  SettingGetAuthenticationInfoData get phoneAuthInfo => _phoneAuthInfo.value;
  final _phoneAuthInfo = SettingGetAuthenticationInfoData().obs;

  /// 是否已认证手机
  int get validPhone => phoneAuthInfo.status == 2 &&
          phoneAuthInfo.url != null &&
          phoneAuthInfo.url!.isNotEmpty &&
          phoneAuthInfo.url == userController.userInfo.phone
      ? 2
      : 0;

  /// 身份认证信息
  SettingGetAuthenticationInfoData get idCardAuthInfo => _idCardAuthInfo.value;
  final _idCardAuthInfo = SettingGetAuthenticationInfoData().obs;

  /// 资质认证信息
  SettingGetAuthenticationInfoData get licenseAuthInfo =>
      _licenseAuthInfo.value;
  final _licenseAuthInfo = SettingGetAuthenticationInfoData().obs;

  /// 微信认证信息
  SettingGetAuthenticationWechatInfoEntity get wechatAuthInfo =>
      _wechatAuthInfo.value;
  final _wechatAuthInfo = SettingGetAuthenticationWechatInfoEntity().obs;

  /// 是否已认证微信
  int get validWechat =>
      wechatAuthInfo.unionid != null && wechatAuthInfo.unionid!.isNotEmpty
          ? 2
          : 0;

  /// 苹果认证信息
  SettingGetAuthenticationInfoData get appleAuthInfo => _appleAuthInfo.value;
  final _appleAuthInfo = SettingGetAuthenticationInfoData().obs;

  /// 是否推广员
  bool get isPromoter => userController.userInfo.promoter == 1;

  /// 获取认证中心消息锁
  final _getAuthenticationInfoLock = Lock();

  /// 获取认证中心消息
  Future<DSLoaderEvent> getAuthenticationInfo({
    bool forceRefresh = false,
  }) async {
    return _getAuthenticationInfoLock.synchronized<DSLoaderEvent>(() async {
      final _result = await Future.wait([
        getAuthenticationInfoService(
          type: 'phone',
          forceRefresh: forceRefresh,
        ),
        getAuthenticationInfoService(
          type: 'idCard',
          forceRefresh: forceRefresh,
        ),
        getAuthenticationWechatInfoService(),
        if (isPromoter)
          getAuthenticationInfoService(
            type: 'license',
            forceRefresh: forceRefresh,
          ),
        if (GetPlatform.isIOS)
          getAuthenticationInfoService(
            type: 'apple',
            forceRefresh: forceRefresh,
          ),
      ]);
      final _phoneAuthInfoResult =
          _result[0] as ApiClientResult<SettingGetAuthenticationInfoData>?;
      if (_phoneAuthInfoResult != null && _phoneAuthInfoResult.isDataValid) {
        _phoneAuthInfo(_phoneAuthInfoResult.data);
      }
      final _idCardAuthInfoResult =
          _result[1] as ApiClientResult<SettingGetAuthenticationInfoData>?;
      if (_idCardAuthInfoResult != null && _idCardAuthInfoResult.isDataValid) {
        _idCardAuthInfo(_idCardAuthInfoResult.data);
      }
      final _wechatAuthInfoResult = _result[2]
          as ApiClientResult<SettingGetAuthenticationWechatInfoEntity>?;
      if (_wechatAuthInfoResult != null && _wechatAuthInfoResult.isDataValid) {
        _wechatAuthInfo(_wechatAuthInfoResult.data);
      }
      if (isPromoter) {
        final _licenseAuthInfoResult =
            _result[3] as ApiClientResult<SettingGetAuthenticationInfoData>?;
        if (_licenseAuthInfoResult != null &&
            _licenseAuthInfoResult.isDataValid) {
          _licenseAuthInfo(_licenseAuthInfoResult.data);
        }
      }
      if (GetPlatform.isIOS) {
        final _appleAuthInfoResult = (isPromoter ? _result[4] : _result[3])
            as ApiClientResult<SettingGetAuthenticationInfoData>?;
        if (_appleAuthInfoResult != null && _appleAuthInfoResult.isDataValid) {
          _appleAuthInfo(_appleAuthInfoResult.data);
        }
      }
      return const DSLoaderEvent.done();
    });
  }

  final _sendWeChatAuthState = randomNumeric(6);

  /// 解绑定微信
  Future<void> toggleBindWechat() async {
    // 先判断是否安装了微信
    final _isWeChatInstalled = await fluwx.isWeChatInstalled;
    // 如果安装了就认证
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
      DSToast.show(text: '获取微信账号失败');
      return;
    } else {
      Logger().debug('wechat is not installed');
      // 提示未安装微信
    }
  }

  /// 微信登录同意事件回调
  Future<void> _toggleBindWechatEvent(fluwx.WeChatAuthResponse res) async {
    if (!res.isSuccessful || res.code == null) {
      DSToast.show(text: res.errStr ?? '微信账号无效');
      return;
    }
    final _validWechat = validWechat == 2;
    final _validMessagePrefix = '${_validWechat ? '解除' : '添加'}认证';
    final _cancelToast = DSToast.show(type: DSToastType.loading);
    final _result = await toggleBindWechatService(
      bind: !_validWechat,
      code: res.code!,
    );
    await _cancelToast();
    // 有效判断
    if (_result == null || !_result.success) {
      DSToast.show(text: _result?.message ?? '$_validMessagePrefix失败');
      return;
    }
    getAuthenticationInfo(forceRefresh: true);
    userController.getUserInfo();
    DSToast.show(text: _result.message ?? '$_validMessagePrefix成功');
  }

  /// 是否发送验证码
  bool get changePhoneIsSendPhoneCode => _changePhoneIsSendPhoneCode.value;
  final _changePhoneIsSendPhoneCode = false.obs;

  /// 设置是否发送验证码
  set changePhoneIsSendPhoneCode(bool value) =>
      _changePhoneIsSendPhoneCode(value);

  /// 验证码
  String get changePhoneCode => _changePhoneCode.value;
  final _changePhoneCode = ''.obs;

  /// 设置验证码
  set changePhoneCode(String value) => _changePhoneCode(value);

  /// 手机
  String get changePhone => _changePhone.value;
  final _changePhone = ''.obs;

  /// 设置手机
  set changePhone(String value) => _changePhone(value);

  /// 最大倒计时
  final _maxCountDownDuration = const Duration(seconds: 60);

  /// 是否倒计时
  bool get isCountDown => _isCountDown.value;
  final _isCountDown = false.obs;

  /// 设置是否倒计时
  set isCountDown(bool value) => _isCountDown(value);

  /// 倒计时
  Duration get countDownDuration => _countDownDuration.value;
  final _countDownDuration = Duration.zero.obs;

  /// 设置倒计时
  set countDownDuration(Duration value) => _countDownDuration(value);

  /// 倒计时开始
  void startCountDown() {
    _changePhoneIsSendPhoneCode(true);
    _countDownTime = DateTime.now();
    _countDownDuration(_maxCountDownDuration);
    _isCountDown(true);
  }

  /// 倒计时结束
  void finishCountDown() {
    _isCountDown(false);
    _countDownDuration(Duration.zero);
  }

  /// 获取认证手机验证码
  Future<void> getChangePhoneCode() async {
    if (!checkPhone(changePhone)) {
      return;
    }
    final _cancelToast = DSToast.show(type: DSToastType.loading, text: '获取中');
    final _result = await getChangePhoneCodeService(
      phone: changePhone,
    );
    // 有效判断
    if (_result.success) {
      // 获取手机验证码成功，开始倒计时
      startCountDown();
    }
    await _cancelToast();
    DSToast.show(text: _result.message ?? '获取验证码失败');
  }

  /// 提交认证手机
  Future<void> commitChangePhone() async {
    if (!checkPhone(changePhone)) {
      return;
    }
    if (!checkPhoneCode(changePhoneCode)) {
      return;
    }
    final _cancelToast = DSToast.show(type: DSToastType.loading, text: '认证中');
    final _result = await changePhoneService(
      captcha: changePhoneCode,
      phone: changePhone,
    );
    await _cancelToast();
    // 有效判断
    if (!_result.success) {
      DSToast.show(text: _result.message ?? '认证失败');
      return;
    }
    getAuthenticationInfo(forceRefresh: true);
    userController.userInfo = userController.userInfo..phone = changePhone;
    userController.getUserInfo();
    DSToast.show(text: '认证成功', multiline: true);
    Get.until((route) => Get.currentRoute == SettingPageKeys.setting);
  }
}
