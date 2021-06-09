import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:permission_handler/permission_handler.dart';

part 'tx_lite_av_sdk_def.dart';

part 'tx_lite_av_sdk_listener.dart';

// part 'tx_lite_av_sdk_live_player.dart';

part 'tx_lite_av_sdk_live_pusher.dart';

part 'tx_lite_av_sdk_live_pusher_controller.dart';

// part 'tx_lite_av_sdk_vod_player.dart';

/// 视图创建完成回调
typedef void OnViewCreated(int id);

/// 直播SDK
class TxLiteAvSdk {
  /// 原生数据通道
  static const MethodChannel _channel = const MethodChannel('tx_lite_av_sdk');

  /// 获取设备版本
  static Future<String?> get platformVersion async {
    return _channel.invokeMethod<String>('getPlatformVersion');
  }

  /// 注册许可
  static Future<String?> registerApp(
    String licenceURL,
    String licenceKey,
  ) async {
    return _channel.invokeMethod<String>(
      'registerApp',
      {
        "licenceURL": licenceURL,
        "licenceKey": licenceKey,
      },
    );
  }
}
