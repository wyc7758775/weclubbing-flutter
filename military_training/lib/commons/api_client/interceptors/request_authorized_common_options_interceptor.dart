import 'package:dio/dio.dart';

// import 'package:hex/hex.dart';
// import 'package:pointycastle/export.dart';
// import 'package:random_string/random_string.dart';

// import 'package:military_training/commons/get_x/get_x.dart';

// import 'package:military_training/routes/sign/controllers/registration_form_controller.dart';
// import 'package:weclubbing_helper/weclubbing_helper.dart';

/// 权限拦截器
class RequestAuthorizedCommonOptionsInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    // final _isSignRegistered = Get.isRegistered<SignController>();
    // SignController? _signController;
    // SignInResponseData? _sign;
    // if (_isSignRegistered) {
    //   _signController = Get.find<SignController>();
    //   _sign = _signController.signInData;
    // }

    // if (
    //     // !options.path.contains('login') &&
    //     _sign != null && _sign.principal != null) {
    //   // 参数
    //   options.queryParameters["nonce"] = randomNumeric(32);
    //   options.queryParameters["principalId"] = _sign.principalId;
    //   options.queryParameters["principal"] = _sign.principal;
    //   options.queryParameters["safety"] = _sign.safety ?? 'safety';
    //   options.queryParameters["timestamp"] =
    //       DateTime.now().millisecondsSinceEpoch.toString();

    //   // 排序
    //   final queryParametersSortedKeys = options.queryParameters.keys.toList()
    //     ..sort((a, b) => a.compareTo(b));
    //   final finalQueryParameters = <String, dynamic>{};
    //   String digestString = '';
    //   for (final key in queryParametersSortedKeys) {
    //     if (options.queryParameters[key] != null) {
    //       finalQueryParameters[key] = options.queryParameters[key];
    //       digestString += '$key${finalQueryParameters[key]}';
    //     }
    //   }
    //   options.queryParameters = finalQueryParameters;
    //   if (_signController!.decryptedSalt != null) {
    //     // 摘要
    //     final hmac = HMac(
    //         SHA256Digest(), 64) // for HMAC SHA-256, block length must be 64
    //       ..init(
    //         KeyParameter(
    //           UtilHelper.stringToBytes(_signController.decryptedSalt!),
    //         ),
    //       );
    //     options.queryParameters["digest"] = HEX.encode(
    //       hmac.process(UtilHelper.stringToBytes(digestString)),
    //     );
    //   }
    // }

    handler.next(options);
  }
}
