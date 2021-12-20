import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:aliyun_push/aliyun_push.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/app/pages/app.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fluwx/fluwx.dart' as fluwx;
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'constants/app_config.dart';

/// app入口
Future<void> run() async {
  // 初始化
  WBAdapterBinding.ensureInitialized();

  // 设备方向，强制竖屏
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  // 初始化阿里云消息推送
  try {
    if (!kReleaseMode) {
      await AliyunPushClient().enableLog(true);
    }
    AliyunPushClient().register(
      appKey: AppConfig.aliyunPushKey,
      appSecret: AppConfig.aliyunPushSecret,
    );
  } catch (error, stackTrace) {
    Logger().debug(
      'init aliyun push',
      error: error,
      stackTrace: stackTrace,
    );
  }

  // 初始化阿里云oss
  try {
    if (!kReleaseMode) {
      AliyunOssClient().enableLog();
    }
    AliyunOssClient().init(AppConfig.aliyunOssInitRequest);
  } catch (error, stackTrace) {
    Logger().debug(
      'init aliyun oss',
      error: error,
      stackTrace: stackTrace,
    );
  }

  // 初始化微信
  try {
    fluwx.registerWxApi(
        appId: AppConfig.wxAppId, universalLink: AppConfig.wxUniversalLink);
  } catch (error, stackTrace) {
    Logger().debug(
      'init wechat',
      error: error,
      stackTrace: stackTrace,
    );
  }

  // 初始化缓存
  try {
    String cryptKey = 'weclubbing_storage';
    if (!kReleaseMode) {
      cryptKey += '_debug';
    }
    await MMKVStorage(cryptKey: cryptKey).initInstance();
  } catch (error, stackTrace) {
    Logger().debug(
      'init mmkv',
      error: error,
      stackTrace: stackTrace,
    );
  }

  // 运行APP
  runApp();
}

/// 运行APP
void runApp() {
  // 错误收集
  if (kReleaseMode) {
    SentryFlutter.init(
      (options) {
        options.dsn =
            'https://32984e6c498b442bb145b99689982e58@o316621.ingest.sentry.io/5781178';
      },
      appRunner: () => runWBAdapterApp(const App()),
    );
  } else {
    runWBAdapterApp(const App());
  }
}
