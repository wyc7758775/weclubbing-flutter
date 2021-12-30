import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/personal_ac_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/repositories/setting_repository.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 数据层服务
mixin SettingService {
  /// app控制器
  final _appController = Get.find<AppController>();

  /// 修改用户信息
  Future<ApiClientResult<void>?> changeUserProfileService({
    String? headimg,
    String? nickname,
    String? sex,
    String? birthday,
  }) async {
    try {
      final _result = await ApiClient().postResult<void>(
        path: SettingApiKeys.changeUserProfile,
        query: <String, dynamic>{
          'headimg': headimg,
          'nickname': nickname,
          'sex': sex,
          'birthday': birthday,
        },
      );
      if (_result.success) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'changeUserProfileService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 修改用户信息
  Future<ApiClientResult<void>?> changeUserIntroService({
    required String intro,
  }) async {
    try {
      final _result = await ApiClient().postResult<void>(
        path: SettingApiKeys.changeUserIntro,
        query: <String, dynamic>{'intro': intro},
      );
      if (_result.success) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'changeUserIntroService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// TODO should delete
  final _settingRepository = SettingRepository();

  ///获取认证状态
  Future<ApiClientResult<PersonalAcEntity>> getPersonalCertFindService({
    String type = "",
  }) async {
    try {
      final _result =
          await _settingRepository.getPersonalCertFindRepository(type: type);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<PersonalAcEntity>();
  }

  // import 'package:flutter/foundation.dart';
  // if (kReleaseMode){ //
  // //release
  // }else {
  // //debug
  // }
  ///获取验证码校验
  Future<ApiClientResult<dynamic>> phoneCaptchaClientService({
    String key = "",
    String url = "",
  }) async {
    try {
      final _result = await _settingRepository.phoneCaptchaClientRepository(
          key: key, url: url);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }

  ///获取验证码
  Future<ApiClientResult> phoneCaptchaClientService2({
    String key = "",
    String captcha = "",
    String phone = "",
  }) async {
    try {
      final _result = await _settingRepository.phoneCaptchaClientRepository2(
          key: key, captcha: captcha, phone: phone);
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }

  ///获取验证码（重置支付密码）
  Future<ApiClientResult> phoneCaptchaClientService3({
    required String key,
    required String captcha,
    required String phone,
  }) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
          path: "/remote/personal/pin/reset/captcha/client",
          query: <String, String>{
            "key": key,
            "captcha": captcha,
            "phone": phone,
          });
      return _result;
    } catch (e) {
      e.printError();
    }
    return ApiClientResult<dynamic>();
  }

  ///获取验证码（找回登录密码）
  Future<ApiClientResult> phoneCaptchaClientService4({
    required String key,
    required String captcha,
    required String phone,
  }) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
          path: "/remote/auth/user/profile/reset/password/captcha/client",
          query: <String, String>{
            "key": key,
            "captcha": captcha,
            "phone": phone,
          });
      return _result;
    } catch (e) {
      e.printError();
    }
    return ApiClientResult<dynamic>();
  }

  ///获取验证码（账户注销）

  Future<ApiClientResult> getDeleteAccountcaptchaService({
    required String key,
    required String captcha,
    required String phone,
  }) async {
    try {
      final _result = await ApiClient().postResult<dynamic>(
          path: "/remote/personal/profile/delete/apply/phone/captcha/client",
          query: <String, String>{
            "key": key,
            "captcha": captcha,
            "phone": phone,
          });
      return _result;
    } catch (e) {
      e.printError();
    }
    return ApiClientResult<dynamic>();
  }

  ///重置支付密码

  Future<ApiClientResult<dynamic>> reSetPayPswService3(
      {required String captcha, required String pin}) async {
    try {
      final rsaPK = _appController.computedRSAPublicKey;
      if (rsaPK == null || _appController.rsaEncryptedSalt16 == null) {
        DSToast.show(text: "获取加密信息失败");
        ApiClientResult<dynamic>();
      } else {
        final _encryptedPin = rsaPK.encrypt(pin);

        final _result = await ApiClient().postResult<dynamic>(
            path: "/remote/personal/pin/reset",
            query: <String, String>{
              // "key":key,
              "captcha": captcha,
              "pin": _encryptedPin,
            });
        return _result;
      }
    } catch (e) {
      e.printError();
    }
    return ApiClientResult<dynamic>();
  }

  ///手机验证
  Future<ApiClientResult> phoneAcActionService({
    String captcha = "",
    String phone = "",
  }) async {
    try {
      final _result = await _settingRepository.phoneAcActionRepository(
          phone: phone, captcha: captcha);
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }

  ///实名认证
  Future<ApiClientResult<dynamic>> realNameAcService({
    String name = "",
    String url = "",
    String urls = "",
    String validST = "",
    String validET = "",
  }) async {
    try {
      final _result = await _settingRepository.realNameAcActionRepository(
          name: name, url: url, urls: urls, validST: validST, validET: validET);
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }

  ///绑定
  Future<ApiClientResult<dynamic>> wechatAcActionService({
    String code = "",
  }) async {
    try {
      // final _result = await _settingRepository.wechatAcActionRepository(code: code);
      // // if (_result.isDataValid) {
      //   return _result;
      // // }
      final _result = await ApiClient().postResult<ApiClientResult<dynamic>>(
          path: "/remote/personal/profile/login/binding/wechat",
          query: <String, String>{
            "code": code,
            // "captcha":captcha,
            // "phone":phone,
            // "pin":_encryptedPin,
          });
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }

  ///解绑
  Future<ApiClientResult<dynamic>> wechatAcUnBindingActionService({
    required String code,
    required String appId,
  }) async {
    try {
      // final _result = await _settingRepository.wechatAcUnBindingActionRepository(code: code);
      // // if (_result.isDataValid) {
      //   return _result;
      // // }

      final _result = await ApiClient().postResult<dynamic>(
          path: "/remote/personal/profile/login/unbinding/wechat",
          query: <String, String>{
            "code": code,
            "appId": appId,
            // "captcha":captcha,
            // "phone":phone,
            // "pin":_encryptedPin,
          });

      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        '解绑',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }

  ///账户注销
  Future<ApiClientResult<dynamic>> deleteAccountService(
      {required String captcha,
      required String pin,
      required String phone}) async {
    try {
      final rsaPK = _appController.computedRSAPublicKey;
      if (rsaPK == null || _appController.rsaEncryptedSalt16 == null) {
        DSToast.show(text: "获取加密信息失败");
        ApiClientResult<dynamic>();
      } else {
        final _encryptedPin = rsaPK.encrypt(pin);

        final _result = await ApiClient().postResult<dynamic>(
            path: "/remote/personal/profile/delete/apply",
            query: <String, String>{
              // "key":key,
              "captcha": captcha,
              "phone": phone,
              // "pin":_encryptedPin,
            });
        return _result;
      }
    } catch (e) {
      e.printError();
    }
    return ApiClientResult<dynamic>();
  }
}
