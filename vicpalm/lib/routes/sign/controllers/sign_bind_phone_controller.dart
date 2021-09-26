// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
//
// import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_service.dart';
// import 'package:com_weclubbing_vicpalm/widgets/tooltip/models/tooltip_controller.dart';
//
// import 'package:fluwx/fluwx.dart';
// import 'package:random_string/random_string.dart';
// import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
//
// /// 控制器
// class SignController extends GetxController with SignService {
//   /// 构造
//   SignController();
//
//   /// 协议提示控制器
//   final agreementTooltipController = DSTooltipController();
//
//   /// 是否同意协议
//   bool get isCheckAgreement => _isCheckAgreement.value;
//   final _isCheckAgreement = false.obs;
//
//   /// 设置是否同意协议
//   set isCheckAgreement(bool value) => _isCheckAgreement(value);
//
//   /// 登录手机号
//   String get signInPhone => _signInPhone.value;
//   final _signInPhone = ''.obs;
//
//   /// 设置登录手机号
//   set signInPhone(String value) => _signInPhone(value);
//
//   /// 登录密码
//   String get signInPassword => _signInPassword.value;
//   final _signInPassword = ''.obs;
//
//   /// 设置登录密码
//   set signInPassword(String value) => _signInPassword(value);
//
//   /// 登录密码是否显示
//   bool get signInPasswordVisible => _signInPasswordVisible.value;
//   final _signInPasswordVisible = false.obs;
//
//   /// 设置登录密码是否显示
//   set signInPasswordVisible(bool value) => _signInPasswordVisible(value);
//
//   /// 初始化
//   Future<void> init() async {
//     // 初始化微信
//     await registerWxApi(
//         appId: AppConfig.wxAppId, universalLink: AppConfig.universalLink);
//     // 微信监听回调
//     weChatResponseEventHandler.distinct((a, b) => a == b).listen((res) {
//       if (res is WeChatAuthResponse) {
//         //判空
//         if (res.code == null) {
//           Logger().debug('sendWeChatAuth code is null');
//         } else {
//           getOpenIdWithCode(res.code!);
//         }
//       }
//     });
//   }
//
//   /// 初始化
//   @override
//   void onInit() {
//     super.onInit();
//     init();
//   }
//
//   /// 登录逻辑
//   Future<void> signInPhonePassword() async {
//     if (!isPhone(signInPhone)) {
//       return;
//     }
//     signInWithUsernameAndPassword(signInPhone, signInPassword);
//   }
//
//   /// 退出登录逻辑
//   @override
//   Future<void> signOut() async {
//     super.signOut();
//   }
//
//   /// 微信登录
//   Future<void> signWechat() async {
//     // 先判断是否安装了微信
//     final result = await isWeChatInstalled;
//     const scope = "snsapi_userinfo";
//     // 生成12位随机数
//     final state = randomNumeric(12);
//
//     // 如果安装了就调用登录
//     if (result == true) {
//       await sendWeChatAuth(scope: scope, state: state).then((value) {
//         Logger().debug('sendWeChatAuth value: $value');
//         // String code = value.code as String;
//         //
//       }).catchError((dynamic onError) {
//         Logger().debug('wechat sendWeChatAuth: $onError');
//       });
//     } else {
//       Logger().debug('wechat is not installed');
//       // 提示未安装微信
//     }
//   }
//
//   /// 绑定手机
//   Future<void> signBindingPhone(
//     // 用户名
//     String phone,
//     // 密码
//     String code,
//   ) async {
//     // 检查手机是否正确
//     if (!isPhone(phone)) {
//       return;
//     }
//     //验证码校验
//     if (!validCode(code)) {
//       return;
//     }
//     signBindingPhoneWithCode(phone, code);
//   }
//
//   /// 获取微信手机绑定 验证码
//   Future<void> getCaptcha(
//     // 用户名
//     String phone,
//   ) async {
//     // 检查手机是否正确
//     if (!isPhone(phone)) {
//       return;
//     }
//     // 生成12位随机数
//     final key = randomNumeric(4);
//     // 后面修改为baseUrl加后缀
//     const url =
//         "https://test.vicpalm.com/weclubbing/remote/valid/phone/wechat/captcha/client";
//     getCaptchaClient(phone, url, key);
//   }
//
//   /// 获取手机注册 验证码
//   Future<void> getRegisterCaptcha(
//     // 用户名
//     String phone,
//   ) async {
//     // // 检查手机是否正确
//     // if (!isPhone(phone)) {
//     //   return;
//     // }
//     // // 生成12位随机数
//     // final key = randomNumeric(4);
//     // // 后面修改为baseUrl加后缀
//     // const url =
//     //     "https://test.vicpalm.com/weclubbing/remote/valid/phone/captcha/client";
//     // getRegisterCaptchaClient(phone, url, key);
//   }
//
//   /// 校验手机注册 验证码
//   Future<void> validRegisterCaptcha(
//     // 用户名
//     String phone,
//     // 验证码
//     String code,
//   ) async {
//     // // 检查手机是否正确
//     // if (!isPhone(phone)) {
//     //   return;
//     // }
//     // // 验证码校验
//     // if (!validCode(code)) {
//     //   return;
//     // }
//     // getRegisterValidCaptcha(phone, code);
//   }
//
//   /// 提交注册
//   Future<void> register(
//     // 密码
//     String password,
//   ) async {
//     // if (password.isEmpty) {
//     //   DSToast.show(text: '密码不能为空');
//     //   return;
//     // }
//     // registerPassword(password);
//   }
//
//   /// 填写手机是否正确
//   bool isPhone(String input) {
//     if (input.isEmpty) {
//       DSToast.show(text: '手机号码为空');
//       return false;
//     } else if (input.length != 11) {
//       DSToast.show(text: '手机号码错误');
//       return false;
//     } else if (!RegExp(r"1[0-9]\d{9}$").hasMatch(input)) {
//       DSToast.show(text: '手机号码错误');
//       return false;
//     } else {
//       return true;
//     }
//   }
//
//   /// 填写验证码是否正确
//   bool validCode(String input) {
//     if (input.isEmpty) {
//       DSToast.show(text: '验证码为空');
//       return false;
//     } else if (!RegExp(r"\d{6}$").hasMatch(input)) {
//       DSToast.show(text: '请输入6位数字验证码');
//       return false;
//     } else {
//       return true;
//     }
//   }
// }
