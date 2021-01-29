import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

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

    return compute<String, dynamic>(parseJson, text);
  };
}
