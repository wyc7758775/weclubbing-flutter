import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

class FlutterEsign {
  static const MethodChannel _channel = MethodChannel('flutter_esign');

  static Future<void> sign(String url) async {
    await _channel.invokeMethod('sign', <String, String>{'url': url});
  }

  /// 单例
  static FlutterEsign? _singleton;

  /// 单例
  factory FlutterEsign() {
    _singleton ??= FlutterEsign._();
    return _singleton!;
  }

  /// 构造
  FlutterEsign._() {
    Future<void> _call(MethodCall call) async {
      debugPrint('FlutterEsign call: $call');
    }

    _channel.setMethodCallHandler(_call);
  }
}
