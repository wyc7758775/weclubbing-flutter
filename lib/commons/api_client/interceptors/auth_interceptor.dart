import 'package:dio/dio.dart';
import 'package:flustars/flustars.dart';
import 'package:hex/hex.dart';
import 'package:pointycastle/export.dart';
import 'package:random_string/random_string.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/helpers/util_helper.dart';

import 'package:weclubbing/routes/app/controllers/app_controller.dart';

import 'package:weclubbing/routes/sign/controllers/sign_controller.dart';
import 'package:weclubbing/routes/sign/models/sign_in_response_model.dart';

/// 权限拦截器
class AuthInterceptor extends Interceptor {
  @override
  Future<RequestOptions> onRequest(RequestOptions options) async {
    /// app 控制器
    final _appController = Get.find<AppController>();

    /// 登录控制器
    final _signController = Get.find<SignController>();

    final String salt16 = _appController.salt16.value;
    final SignInModel sign = _signController.signInData.value;
    final String encryptedSalt = _signController.decryptedSalt;

    if (!options.path.contains('login') &&
        salt16 != null &&
        encryptedSalt != null &&
        sign != null &&
        sign.principal != null) {
      // 参数
      options.queryParameters["nonce"] = randomNumeric(32);
      options.queryParameters["principal"] = sign.principal;
      options.queryParameters["timestamp"] = DateUtil.getNowDateMs().toString();

      // 排序
      final queryParametersSortedKeys = options.queryParameters.keys.toList()
        ..sort((a, b) => a.compareTo(b));
      final finalQueryParameters = <String, dynamic>{};
      String digestString = '';
      for (final key in queryParametersSortedKeys) {
        if (options.queryParameters[key] != null) {
          finalQueryParameters[key] = options.queryParameters[key];
          digestString += '$key${finalQueryParameters[key]}';
        }
      }
      options.queryParameters = finalQueryParameters;
      // 摘要
      final hmac =
          HMac(SHA256Digest(), 64) // for HMAC SHA-256, block length must be 64
            ..init(
              KeyParameter(
                UtilHelper.stringToBytes(_signController.decryptedSalt),
              ),
            );
      options.queryParameters["digest"] = HEX.encode(
        hmac.process(
          UtilHelper.stringToBytes(
            digestString,
          ),
        ),
      );
    }

    return options;
  }
}
