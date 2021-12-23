import 'dart:io';

import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart';
import 'package:screen_adapter/screen_adapter.dart';

import 'urls.dart';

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

  /// 应用中文名称
  static const String appNameCN = '掌创人生';

  /// 应用icon
  static const String appLogo = 'assets/images/ic_launcher_android.png';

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

  ///  张创人生aapid
  static const miniAppId = 'wx827e01ca3d4ec7d5';

  /// 微信注册的网址link
  static const wxUniversalLink =
      'https://www.vicpalm.com/.well-known/apple-app-site-association';

  /// 微信小程序id
  static const wxMinId = 'gh_71345c071922';

  /// 高德地图key
  static const aMapKey = AMapApiKey(
    iosKey: 'f16a95d5a34fcc9c6ff3aec97ac3fcbe',
    androidKey: '0b09fa5657c4382b4addd7dc580b291b',
  );

  /// 高德地图web服务key
  static const aMapWebKey = "0aed5621ebd3744d33e0165dcc613e5d";

  /// 高德地图js  key
  static const aMapJsKey = "669d6c62b6d5f61c4275deadb8b43657";

  /// 阿里云消息推送 key
  static final aliyunPushKey = Platform.isIOS ? '25822032' : '24953114';

  /// 阿里云消息推送 secret
  static final aliyunPushSecret = Platform.isIOS
      ? '1c764b81a6f71664c663d420112910af'
      : '19691a448faf24db97d75201b9da439d';

  /// 阿里云oss
  static final aliyunOssInitRequest = AliyunOssInitRequest(
    serverUrl: '${Urls.apiUrl}/remote/oss/sts/url',
    endpoint: 'https://oss-cn-shenzhen.aliyuncs.com',
  );
}
