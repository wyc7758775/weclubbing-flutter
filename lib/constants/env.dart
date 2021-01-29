// 应用环境

import 'package:flutter/foundation.dart' as foundation;
import 'package:meta/meta.dart';

import 'package:weclubbing/constants/urls.dart';

/// 应用环境配置类型
class EnvData {
  /// 是否调试
  final bool debug;

  /// 调试下是否显示 banner
  final bool debugShowCheckedModeBanner;

  /// 调试下是否显示 material grid
  final bool debugShowMaterialGrid;

  /// 调试下 api 客户端实例
  final bool debugApiClient;

  /// 调试下 api 链接前缀
  final String apiBaseUrl;

  /// 初始化
  EnvData({
    @required this.debug,
    @required this.debugShowCheckedModeBanner,
    @required this.debugShowMaterialGrid,
    @required this.debugApiClient,
    @required this.apiBaseUrl,
  });
}

// ignore: avoid_classes_with_only_static_members
/// 应用环境类
class Env {
  /// 应用环境配置
  static EnvData _env;

  /// 获取应用环境配置
  static EnvData get data => _env;

  /// 是否发布
  static final bool isRelease = foundation.kReleaseMode;

  /// 是否调试
  static final bool isDebug = !foundation.kReleaseMode;

  /// 初始化应用环境
  static void init() {
    _env = isRelease ? Env.prod : Env.dev;
  }

  /// 应用调试环境配置
  static final EnvData dev = EnvData(
    debug: true,
    debugShowCheckedModeBanner: false,
    debugShowMaterialGrid: false,
    debugApiClient: true,
    apiBaseUrl: Urls.developmentApiUrl,
  );

  /// 应用开发环境配置
  static final EnvData prod = EnvData(
    debug: false,
    debugShowCheckedModeBanner: false,
    debugShowMaterialGrid: false,
    debugApiClient: false,
    apiBaseUrl: Urls.releaseApiUrl,
  );
}
