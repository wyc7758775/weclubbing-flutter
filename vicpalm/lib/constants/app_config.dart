import 'dart:io';

import 'package:flutter/foundation.dart';

import 'package:amap_flutter_base/amap_flutter_base.dart';

import 'package:screen_adapter/screen_adapter.dart';

/// 应用设置
class AppConfig {
  /// 单例
  factory AppConfig() {
    _singleton ??= AppConfig._();
    return _singleton!;
  }

  /// 单例
  static AppConfig? _singleton;

  /// 构造
  AppConfig._();

  /// 应用名称
  static const String appName = 'weclubbing';

  /// 应用描述
  static const String appDescription = 'weclubbing';

  /// 应用版本
  static const appVersion = '1.0.0';

  /// 区分app和小程序标识
  static const client = 'dart.flutter';

  /// 区分平台标识
  static String platform = Platform.operatingSystem;

  /// 区分行业APP标识
  static const industry = 'vicpalm';

  /// 设计稿尺寸
  static const screenAdapterDesignSize = ScreenAdapterDesignSize(
      // width: 375.0,
      // height: 667.0,
      // pixelRatio: 2.0,
      );

  /// 环信 appKey
  /// 正式服：1138190715085099#zstalk 测试服：1138190715085099#test
  static const easeMobAppKey =
      kReleaseMode ? '1138190715085099#zstalk' : '1138190715085099#test';

  /// 微信appid
  static const wxAppId = 'wxb76f085893553aa2';

  /// 微信注册的网址link
  static const wxUniversalLink =
      'https://www.vicpalm.com/.well-known/apple-app-site-association';

  /// 微信小程序id
  static const wxMinId = 'gh_71345c071922';

  /// 高德地图 app key
  static const aMapKey = kReleaseMode
      ? AMapApiKey(
          iosKey: 'f16a95d5a34fcc9c6ff3aec97ac3fcbe',
          androidKey: 'b09fa5657c4382b4addd7dc580b291b',
        )
      : AMapApiKey(
          iosKey: 'ba5298fb00c4a9afe1d7375d88b34d70',
          androidKey: 'ba8d47a366a291c70668f698ce8bcdd',
        );

  /// 高德地图 web key
  static const aMapWebKey = 'd6c62b6d5f61c4275deadb8b43657';
}
