import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_service.dart';

import 'package:fluwx/fluwx.dart';
import 'package:random_string/random_string.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';

/// 控制器
class SignController extends GetxController with SignService {
  /// 构造
  SignController();

  /// 初始化
  void init() {
    // 初始化微信
    initFluWx();

    // 监听回调
    weChatResponseEventHandler.distinct((a, b) => a == b).listen((res) {
      if (res is WeChatAuthResponse) {
        //判空
        if (res.code == null) {
          Logger().debug('sendWeChatAuth code is null');
        } else {
          getOpenIdWithCode(res.code!);
        }
      }
    });
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 登录逻辑
  Future<void> signIn(
      // 用户名
      String username,
      // 密码
      String password,
      // 登录方式(mobile)
      {String loginType = 'mobile'}) async {
    signInWithUsernameAndPassword(username, password, loginType: loginType);
  }

  /// 退出登录逻辑
  @override
  Future<void> signOut() async {
    super.signOut();
  }

  /// 微信注册
  Future<void> initFluWx() async {
    await registerWxApi(
        appId: AppConfig.wxAppId,
        universalLink:
        AppConfig.universalLink);
  }

  /// 微信登录
  Future<void> signWechat() async {
    // 先判断是否安装了微信
    final result = await isWeChatInstalled;

    const scope = "snsapi_userinfo";
    // 生成12位随机数
    final state = randomNumeric(12);

    // 如果安装了就调用登录
    if (result == true) {
      await sendWeChatAuth(scope: scope, state: state).then((value) {
        Logger().debug('sendWeChatAuth value: $value');
        // String code = value.code as String;
        //
      }).catchError((dynamic onError) {
        Logger().debug('wechat sendWeChatAuth: $onError');
      });
    } else {
      Logger().debug('wechat is not installed');
      // 提示未安装微信
    }
  }

  /// 绑定手机
  Future<void> signBindingPhone(
      // 用户名
      String phone,
      // 密码
      String code) async {
    signBindingPhoneWithCode(phone, code);
  }

  /// 获取验证码
  Future<void> getCaptcha(
      // 用户名
      String phone,
      ) async {
    // 生成12位随机数
    final key = randomNumeric(4);
    // 后面修改为baseUrl加后缀
    const url = "https://test.vicpalm.com/weclubbing/remote/valid/phone/wechat/captcha/client";
    getCaptchaClient(phone, url, key);
  }
}
