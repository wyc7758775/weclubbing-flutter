import 'dart:io';

// import 'package:amap_flutter_base/amap_flutter_base.dart';
// import 'package:flutter/foundation.dart';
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
  static const screenAdapterDesignSize = ScreenAdapterDesign(
      // width: 375.0,
      // height: 667.0,
      // pixelRatio: 2.0,
      );

  /// 环信 appKey
  /// 正式服：1138190715085099#zstalk 测试服：1138190715085099#test
  /// kReleaseMode ? '1138190715085099#zstalk' :
  static const easeMobAppKey = '1138190715085099#test';

  /// 微信appid
  static const wxAppId = 'wxb76f085893553aa2';

  /// 微信注册的网址link
  static const wxUniversalLink =
      'https://www.vicpalm.com/.well-known/apple-app-site-association';

  /// 微信小程序id
  static const wxMinId = 'gh_71345c071922';

  /// 高德地图key
  // static const aMapKey = AMapApiKey(
  //   iosKey: '4b76d343bc286f4ffc70f6c6aab972b6',
  //   androidKey: '0fdb87e8da451735acffd3324ce77829',
  // );

  /// 高德地图web服务key
  static const aMapWebKey = "0aed5621ebd3744d33e0165dcc613e5d";

  /// 高德地图js  key
  static const aMapJsKey = "669d6c62b6d5f61c4275deadb8b43657";

  static const squareImage =
      "http://5b0988e595225.cdn.sohucs.com/images/20171020/232391a8eefd4637a68ff8b9e6e0bb6c.jpeg";

  static const imageArray = [
    "http://5b0988e595225.cdn.sohucs.com/images/20171020/f79ec9f48fe842b2bc133100648c2ac4.jpeg",
    "http://5b0988e595225.cdn.sohucs.com/images/20171020/aee82f172ec645be86a26f985688af7a.jpeg",
    "http://5b0988e595225.cdn.sohucs.com/images/20171020/232391a8eefd4637a68ff8b9e6e0bb6c.jpeg",
    "http://5b0988e595225.cdn.sohucs.com/images/20171020/01a127721e744994aa42ae0999aaae7f.jpeg",
    "http://5b0988e595225.cdn.sohucs.com/images/20171020/daf191ed084648d8af780a888d64afef.jpeg",
    "http://5b0988e595225.cdn.sohucs.com/images/20171020/3665d014f4e24a4ead86fced51916124.jpeg",
  ];
}
