import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_aliplayer/flutter_alilistplayer.dart';

class FlutterAliPlayerFactory {
  static MethodChannel methodChannel =
      MethodChannel("plugins.flutter_aliplayer_factory");

  static FlutterAliListPlayer createAliListPlayer({String? playerId}) {
    FlutterAliListPlayer flutterAliListPlayer =
        FlutterAliListPlayer.init(id: playerId);
    flutterAliListPlayer.create();
    return flutterAliListPlayer;
  }

  static FlutterAliplayer createAliPlayer({String? playerId}) {
    FlutterAliplayer flutterAliplayer = FlutterAliplayer.init(id: playerId);
    flutterAliplayer.create();
    return flutterAliplayer;
  }

  static Future<void> initService(Uint8List byteData) {
    return methodChannel.invokeMethod("initService", byteData);
  }
}
