import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:dio/dio.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';

/// 适配器
class IsolateTransformer extends DefaultTransformer {
  /// 初始化
  IsolateTransformer({int minLength = 5000})
      : super(jsonDecodeCallback: getJsonDecodeCallback(minLength: minLength));
}

/// json 解析
dynamic parseJson(String response) {
  return jsonDecode(response);
}

/// isolate
/// 字符长度大于5000，开compute线程后台解析
/// TODO 仔细评估数据量，若线程过多，极易产生崩溃
JsonDecodeCallback getJsonDecodeCallback({int minLength = 5000}) {
  return (String text) {
    if (text.isNotEmpty && minLength > 0 && text.length > minLength) {
      try {
        return compute<String, dynamic>(parseJson, text);
      } catch (error, stackTrace) {
        Logger().debug('IsolateTransformer compute parseJson error: $error}');
        Sentry.captureException(
          error,
          stackTrace: stackTrace,
        );
      }
    }

    try {
      return parseJson(text);
    } catch (error, stackTrace) {
      Logger().debug('IsolateTransformer parseJson error: $error}');
      Sentry.captureException(
        error,
        stackTrace: stackTrace,
      );
    }
    return null;
  };
}
