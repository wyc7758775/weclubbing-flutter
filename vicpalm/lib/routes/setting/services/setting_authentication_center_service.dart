import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/setting_get_authentication_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/setting_get_authentication_wechat_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/api_keys.dart';
import 'package:dio_http_cache/dio_http_cache.dart';
import 'package:random_string/random_string.dart';

/// 数据层服务
mixin SettingAuthenticationCenterService {
  /// app控制器
  final _appController = Get.find<AppController>();

  /// 统一的四位随机数
  final _getChangePhoneCaptchaKey = randomNumeric(4);

  /// 获取认证信息
  Future<ApiClientResult<SettingGetAuthenticationInfoData>?>
      getAuthenticationInfoService({
    required String type,
    bool forceRefresh = false,
  }) async {
    try {
      final _query = <String, dynamic>{'type': type};
      final _result =
          await ApiClient().getResult<SettingGetAuthenticationInfoData>(
        path: SettingApiKeys.getAuthenticationInfo,
        query: _query,
        options: buildCacheOptions(
          const Duration(minutes: 5),
          primaryKey: SettingApiKeys.getAuthenticationInfo,
          subKey: _query.toString(),
          forceRefresh: forceRefresh,
        ),
      );
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'getAuthenticationInfoService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取微信认证信息
  Future<ApiClientResult<SettingGetAuthenticationWechatInfoEntity>?>
      getAuthenticationWechatInfoService({
    bool forceRefresh = false,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<SettingGetAuthenticationWechatInfoEntity>(
        path: SettingApiKeys.getAuthenticationWechatInfo,
        options: buildCacheOptions(
          const Duration(minutes: 5),
          primaryKey: SettingApiKeys.getAuthenticationWechatInfo,
          forceRefresh: forceRefresh,
        ),
      );
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'getAuthenticationWechatInfoService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 解绑定微信
  Future<ApiClientResult<void>?> toggleBindWechatService({
    required bool bind,
    required String code,
  }) async {
    try {
      final _result = await ApiClient().postResult<void>(
        path: bind ? SettingApiKeys.bindWechat : SettingApiKeys.unbindWechat,
        query: <String, dynamic>{'code': code},
      );
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'toggleBindWechatService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取修改手机验证码
  Future<ApiClientResult<void>> getChangePhoneCodeService(
      {required String phone}) async {
    final _url = '${Urls.apiUrl}${SettingApiKeys.getChangePhoneCode}';
    try {
      final _rsaEncryptedSalt16 = await _appController.rsaEncryptedSalt16Async;
      if (_rsaEncryptedSalt16 == null) {
        return const ApiClientResult<void>(message: '获取加密信息失败');
      }
      // 加密
      final _encryptedUrl = _appController.salt16EncryptorEncrypt(_url);
      // 获取手机验证码秘钥
      final _result = await ApiClient().postResult<String>(
        path: SignApiKeys.getCaptchaSecret,
        query: <String, dynamic>{
          'url': _encryptedUrl,
          'key': _rsaEncryptedSalt16,
        },
      );
      // 有效判断
      if (!_result.isDataValid) {
        return ApiClientResult<void>(
          message: _result.message ?? '获取验证码秘钥失败',
        );
      }
      // 解密
      final _secret = _result.data!;
      final _decryptedSecret = _appController.salt16EncryptorDecrypt(_secret);
      // 获取手机验证码
      final _result2 = await ApiClient().postResult<String>(
        path: SettingApiKeys.getChangePhoneCode,
        query: <String, dynamic>{
          'phone': phone,
          'captcha': _decryptedSecret,
          'key': _getChangePhoneCaptchaKey,
        },
      );
      // 有效判断, 成功与否 data 为空，所以这里使用 success
      if (!_result2.success) {
        return ApiClientResult<void>(
          message: _result2.message ?? '获取验证码失败',
        );
      }
      return ApiClientResult(
        result: _result2.result,
        resultCode: _result2.resultCode,
        message: _result2.message,
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getChangePhoneCodeService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return const ApiClientResult<void>(message: '获取验证码失败');
  }

  /// 修改手机
  Future<ApiClientResult<void>> changePhoneService({
    // 验证码
    required String captcha,
    // 手机号
    required String phone,
  }) async {
    try {
      final _result = await ApiClient().postResult<String>(
        path: SettingApiKeys.changePhone,
        query: <String, dynamic>{
          'captcha': captcha,
          'phone': phone,
        },
      );
      // 有效判断, 成功与否 data 为空，所以这里使用 success
      if (_result.success) {
        return ApiClientResult(
          result: true,
          resultCode: _result.resultCode,
          message: _result.message,
        );
      }
      return ApiClientResult<void>(
        resultCode: _result.resultCode,
        message: _result.message ?? '认证失败',
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'changePhoneService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return const ApiClientResult<void>(message: '认证失败');
  }
}
