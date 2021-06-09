import 'dart:async';

import 'package:flutter/services.dart';

///
class BackToDesktop {
  static const MethodChannel _channel = const MethodChannel('back_to_desktop');

  ///
  static Future<void> backToDesktop() {
    return _channel.invokeMethod("backToDesktop");
  }
}
