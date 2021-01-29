// 静态链接

/// 静态链接类
class Urls {
  Urls._();

  /// api 后缀
  static const String apiSuffix = '/weclubbing';

  /// 发布环境 api
  static const String releaseApiUrl = 'https://vicpalm.com$apiSuffix';

  /// 开发环境 api
  static const String developmentApiUrl = 'https://test.vicpalm.com$apiSuffix';

  /// 发布环境媒体资源前缀
  static const String releaseMediaPrefix = 'https://vicpalm.com$apiSuffix';

  /// 开发环境媒体资源前缀
  static const String developmentMediaPrefix =
      'https://test.vicpalm.com$apiSuffix';
}
