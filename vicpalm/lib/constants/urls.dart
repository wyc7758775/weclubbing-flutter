// import 'package:flutter/foundation.dart';

/// 静态链接类
class Urls {
  /// 单例
  factory Urls() {
    _singleton ??= Urls._();
    return _singleton!;
  }

  /// 单例
  static Urls? _singleton;

  /// 构造
  Urls._();

  /// api 后缀
  static const String _apiSuffix = '/weclubbing';

  /// 发布环境 api
  static const String _releaseApiUrl = 'https://vicpalm.com$_apiSuffix';

  /// 开发环境 api
  static const String _developmentApiUrl =
      'https://test.vicpalm.com$_apiSuffix';

  /// 发布环境媒体资源前缀
  static const String _releaseMediaPrefix = 'https://vicpalm.com$_apiSuffix';

  /// 开发环境媒体资源前缀
  static const String developmentMediaPrefix =
      'https://test.vicpalm.com$_apiSuffix';

  /// 根据环境返回 api
  /// kReleaseMode ? _releaseApiUrl :
  static String apiUrl = _developmentApiUrl;

  /// 根据环境返回媒体资源前缀
  /// kReleaseMode ? _releaseMediaPrefix :
  static String mediaPrefix = developmentMediaPrefix;

  /// kReleaseMode ? 'ws://lpush.vicpalm.com:9091/' :
  static String wsUrl = 'ws://test.vicpalm.com:9091/';

  /// 协议

  /// 用户协议
  static const String userAgreementUrl =
      'https://oss.vicpalm.com/static/weclubbing/protocol-zcrs/user_agreement.html?id=allShow';
}
