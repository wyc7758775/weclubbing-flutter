import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/dc/dc.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/api_urls.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/get_wechat_open_id_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/repositories/sign_repository.dart';

/// 数据层服务
mixin SignService {
  /// 请求
  final _signRepository = SignRepository();

  /// 使用账号密码登录
  Future<DC<SignInResponseData>> signInUsernamePasswordService({
    // 用户名
    required String username,
    // 密码
    required String password,
    // 加密后的 salt16
    required String encryptedSalt16,
    // 登录方式(mobile)
    String loginType = 'mobile',
  }) async {
    ApiClientResult<SignInResponseData>? _result;
    try {
      _result = await ApiClient().postResult(
        path: SignApiUrls.signInUsernamePassword,
        query: <String, String>{
          'username': username,
          'password': password,
          'loginType': loginType,
          'key': encryptedSalt16,
        },
      );
      // 有效判断
      if (_result.isDataValid &&
          _result.data!.id != null &&
          _result.data!.salt != null &&
          _result.data!.principal != null) {
        return DC<SignInResponseData>.data(
          data: _result.data!,
          code: _result.resultCode,
          message: _result.message,
        );
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'signInUsernamePassword',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DC<SignInResponseData>.error(
      code: _result?.resultCode,
      message: _result?.message ?? '登录失败',
    );
    // ApiClientResult<SignInResponseData>? _result;
    // try {
    //   _result = await _signRepository.signInUsernamePassword(
    //     username: username,
    //     password: password,
    //     loginType: loginType,
    //     key: encryptedSalt16,
    //   );
    //   // 有效判断
    //   if (_result.isDataValid &&
    //       _result.data!.id != null &&
    //       _result.data!.salt != null &&
    //       _result.data!.principal != null) {
    //     return DC<SignInResponseData>.data(
    //       data: _result.data!,
    //       code: _result.resultCode,
    //       message: _result.message,
    //     );
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'signInUsernamePassword',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }
    // return DC<SignInResponseData>.error(
    //   code: _result?.resultCode,
    //   message: _result?.message ?? '登录失败',
    // );
  }

  /// 获取微信openId
  Future<DC<GetWechatOpenIdResponseData>> getWechatOpenIdService(
      {required String code}) async {
    ApiClientResult<GetWechatOpenIdResponseData>? _result;
    try {
      // 微信登录请求
      _result = await _signRepository.getWechatOpenId(code: code);
      // 有效判断
      if (_result.isDataValid &&
          _result.data!.openid != null &&
          _result.data!.unionid != null) {
        return DC<GetWechatOpenIdResponseData>.data(
          data: _result.data!,
          code: _result.resultCode,
          message: _result.message,
        );
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getWechatOpenId',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DC<GetWechatOpenIdResponseData>.error(
      code: _result?.resultCode,
      message: _result?.message ?? '获取微信账号失败',
    );
  }

  /// 微信登录
  Future<DC<SignInResponseData>> signInWechatService({
    // 获取的openid
    required String openId,
    // 唯一id
    required String unionId,
    // 加密后的 salt16
    required String encryptedSalt16,
    // 微信appid
    String appId = AppConfig.wxAppId,
    // 手机号码
    String? phone,
  }) async {
    ApiClientResult<SignInResponseData>? _result;
    try {
      _result = await _signRepository.signInWechat(
        appId: appId,
        openId: openId,
        unionId: unionId,
        phone: phone,
        key: encryptedSalt16,
      );
      // 判断是否绑定了手机，没有绑定手机不创建新用户, 需要跳转到绑定手机界面
      if (_result.resultCode != null && _result.resultCode == 'user_not_find') {
        return DC<SignInResponseData>.error(
          code: _result.resultCode,
          message: _result.message ?? '新用户请先绑定手机号',
        );
      }
      // 有效判断
      if (_result.isDataValid &&
          _result.data!.id != null &&
          _result.data!.salt != null &&
          _result.data!.principal != null) {
        return DC<SignInResponseData>.data(
          data: _result.data!,
          code: _result.resultCode,
          message: _result.message,
        );
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'signInWechat',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DC<SignInResponseData>.error(
      code: _result?.resultCode,
      message: _result?.message ?? '微信登录失败',
    );
  }
}
