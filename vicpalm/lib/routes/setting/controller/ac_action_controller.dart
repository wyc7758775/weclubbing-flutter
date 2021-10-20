import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/app/services/app_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/personal_ac_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:random_string/random_string.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 控制器
class AcActionController extends GetxController
    with SettingService, AppService, UserService {
  /// 构造
  AcActionController();

  final personalAppleAcEntity = PersonalAcEntity().obs;

  final phoneString = "".obs;
  final code = "".obs;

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

      final result2 = await phoneCaptchaClientService2(
          key: _getSignBindPhoneCaptchaKey,
          captcha: _decryptedSecret,
          phone: phoneString.value);
      print("获取验证码" + result2.toJson().toString());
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
        '获取验证码',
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

  /// 获取验证码
  Future<ApiClientResult<dynamic>> phoneAcAction({
    String captcha="",
    String phone="",
    required PublicCallback block,
  }) async {

    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '认证中');
    try {
      // if (index=="1"||index==1){
      //   subbranchList.clear();
      // }


      final result = await phoneAcActionService(phone: phone, captcha: captcha);
      print("验证" + result.toJson().toString());
      // ApiClientResult<dynamic> model = result;
      // final dynamic entity = model.data!;

      print("验证" + result.toJson().toString());
      await _toastCancel();
      ApiClientResult dic = result as ApiClientResult;
      DSToast.show(text:  dic.message as String);
      final bool isOk = dic.result as bool;
      if (isOk){
block("");
      }else{

      }




      return result;
    } catch (error, stackTrace) {
      await _toastCancel();
      Logger().debug(
        '验证',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<dynamic>();
  }






}
