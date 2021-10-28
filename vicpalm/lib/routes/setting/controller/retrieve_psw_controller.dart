import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/app/services/app_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:random_string/random_string.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';


/// 控制器
class RetrievePswController extends GetxController with SettingService, AppService, UserService  {
  /// 构造
  RetrievePswController();

  final passwordVisible = false.obs;



  final phoneString = "".obs;
  final code = "".obs;
  final psw = "".obs;
  final psw2 = "".obs;

  /// 统一的四位随机数
  final _getSignBindPhoneCaptchaKey = randomNumeric(4);

  /// 是否发送验证码
  bool get signBindPhoneIsSendPhoneCode => _signBindPhoneIsSendPhoneCode.value;
  final _signBindPhoneIsSendPhoneCode = false.obs;

  /// 倒计时开始时间
  DateTime? _countDownTime;

  /// 倒计时
  Duration get countDownDuration => _countDownDuration.value;
  final _countDownDuration = Duration.zero.obs;

  /// 最大倒计时
  final _maxCountDownDuration = const Duration(seconds: 60);

  /// 是否倒计时
  bool get isCountDown => _isCountDown.value;
  final _isCountDown = false.obs;

  /// 获取验证码
  Future<ApiClientResult<dynamic>> phoneCaptchaClientAction({
    String key = "",
    String url = "",
  }) async {

    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '获取中');
    try {
      // if (index=="1"||index==1){
      //   subbranchList.clear();
      // }


      final result = await phoneCaptchaClientService(key: key, url: url);
      print("获取验证码校验" + result.toJson().toString());
      ApiClientResult<dynamic> model = result;
      final dynamic entity = model.data!;

      // // 解密
      final _secret = entity as String;
      final _decryptedSecret = salt16EncryptorDecrypt(_secret);

      final dynamic result2 = await phoneCaptchaClientService4(
          key: _getSignBindPhoneCaptchaKey,
          captcha: _decryptedSecret,
          phone: phoneString.value) as dynamic;
      print("获取验证码结果");
      await _toastCancel();
      ApiClientResult dic = result2 as ApiClientResult;

      final bool isOk = dic.result as bool;

      if (isOk){
        startCountDown();
      }else{

      }


      DSToast.show(text:  dic.message as String);

      return result;
    } catch (error, stackTrace) {
      await _toastCancel();
      Logger().debug(
        '获取验证码校验',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<dynamic>();
  }

  /// 倒计时开始
  void startCountDown() {
    _signBindPhoneIsSendPhoneCode(true);
    _countDownTime = DateTime.now();
    _countDownDuration(_maxCountDownDuration);
    _isCountDown(true);
  }

  /// 倒计时结束
  void finishCountDown() {
    _isCountDown(false);
    _countDownDuration(Duration.zero);
  }

  Future<ApiClientResult<dynamic>> reSetLoginPswByCodeAction({
    // 手机号码
    required String phone,
    // 验证码
    required String captcha,
    // 密码
    required String password,
    required PublicCallback block
  }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), ()  {
      print("2秒后执行");
      _toastCancel();
    });
    try {
      ApiClientResult result = await loginPswChangeByCodeService(phone:phone,captcha: captcha ,password:password);
      print("找回密码" + result.toJson().toString());
      _toastCancel();
      if (result.result == true){
        block(result.result);
      }else{

      }
      DSToast.show(text:  result.message as String);
    } catch (e) {
      _toastCancel();
      e.printError();
    }
    return ApiClientResult<dynamic>();
  }





}