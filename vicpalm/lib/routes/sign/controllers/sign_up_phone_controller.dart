import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_up_service.dart';

import 'package:random_string/random_string.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class SignUpPhoneControllerController extends GetxController with SignUpService {
  /// 构造
  SignUpPhoneControllerController();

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

  /// 初始化
  Future<void> init() async {}

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }


  /// 获取手机注册 验证码
  Future<void> getRegisterCaptcha(
    // 用户名
    String phone,
  ) async {
    // 检查手机是否正确
    if (!isPhone(phone)) {
      return;
    }
    // 生成12位随机数
    final key = randomNumeric(4);
    // 后面修改为baseUrl加后缀
    const url =
        "https://test.vicpalm.com/weclubbing/remote/valid/phone/captcha/client";
    getRegisterCaptchaClient(phone, url, key);
  }

  /// 校验手机注册 验证码
  Future<void> validRegisterCaptcha(
    // 用户名
    String phone,
    // 验证码
    String code,
  ) async {
    // 检查手机是否正确
    if (!isPhone(phone)) {
      return;
    }
    // 验证码校验
    if (!validCode(code)) {
      return;
    }
    getRegisterValidCaptcha(phone, code);
  }

  /// 提交注册
  Future<void> register(
    // 密码
    String password,
  ) async {
    if (password.isEmpty) {
      DSToast.show(text: '密码不能为空');
      return;
    }
    registerPassword(password);
  }

  /// 填写手机是否正确
  bool isPhone(String input) {
    if (input.isEmpty) {
      DSToast.show(text: '手机号码为空');
      return false;
    } else if (input.length != 11) {
      DSToast.show(text: '手机号码错误');
      return false;
    } else if (!RegExp(r"1[0-9]\d{9}$").hasMatch(input)) {
      DSToast.show(text: '手机号码错误');
      return false;
    } else {
      return true;
    }
  }

  /// 填写验证码是否正确
  bool validCode(String input) {
    if (input.isEmpty) {
      DSToast.show(text: '验证码为空');
      return false;
    } else if (!RegExp(r"\d{6}$").hasMatch(input)) {
      DSToast.show(text: '请输入6位数字验证码');
      return false;
    } else {
      return true;
    }
  }
}
