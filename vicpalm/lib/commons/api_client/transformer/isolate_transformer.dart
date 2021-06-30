import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:dio/dio.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';

/// 适配器
class IsolateTransformer extends DefaultTransformer {
  /// 初始化
  IsolateTransformer({
    int minLength = 0,
    bool disableOnWeb = true,
  }) : super(
          jsonDecodeCallback: getJsonDecodeCallback(
            minLength: minLength,
            disableOnWeb: disableOnWeb,
          ),
        );
}

/// json 解析
dynamic parseJson(String response) {
  return jsonDecode(response);
}

/// isolate
JsonDecodeCallback getJsonDecodeCallback({
  int minLength = 100,
  bool disableOnWeb = true,
}) {
  return (String text) {
    if (text.isEmpty || text.length < minLength || (kIsWeb && disableOnWeb)) {
      return parseJson(text);
    }

    try {
      return compute<String, dynamic>(parseJson, text);
    } catch (error, stackTrace) {
      Logger().debug('IsolateTransformer error: $error}');
      Sentry.captureException(
        error,
        stackTrace: stackTrace,
      );
      return null;
    }
  };
}
