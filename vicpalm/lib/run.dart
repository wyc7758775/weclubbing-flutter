import 'package:fl_umeng/fl_umeng.dart';
import 'package:aliyun_oos_pro/aliyun_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';
import 'package:fluwx/fluwx.dart' as fluwx;

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/app/pages/app.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';

import 'constants/app_config.dart';

import 'widgets/screen_adapter/screen_adapter.dart';

/// app入口
Future<void> run() async {
  /// 初始化
  // WidgetsFlutterBinding.ensureInitialized();
  ScreenAdapterBinding.ensureInitialized();

  /// 设备方向，强制竖屏
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  /// TODO: 注册友盟
  if (kReleaseMode) {
    initWithUM(
      androidAppKey: '60bbafb24d0228352bbd14f0',
      iosAppKey: '60bbaf1b799cce47f936317c',
      channel: 'main',
    );
  }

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

  try {
    await AliyunOssClient().enableLog();
    await AliyunOssClient().init(
      const AliyunOssInitRequest(
        serverUrl: 'https://test.vicpalm.com/weclubbing/remote/oss/sts/url',
        endpoint: 'https://oss-cn-shenzhen.aliyuncs.com',
      ),
    );
    AliyunController().init(
      serviceUrl: 'https://test.vicpalm.com/weclubbing/remote/oss/sts/url',
      endpoint: 'https://oss-cn-shenzhen.aliyuncs.com',
    );
  } catch (error, stackTrace) {
    Logger().debug(
      'init aliyun oss',
      error: error,
      stackTrace: stackTrace,
    );
  }

  // 初始化微信
  try {
    await fluwx.registerWxApi(
        appId: AppConfig.wxAppId, universalLink: AppConfig.wxUniversalLink);
  } catch (error, stackTrace) {
    Logger().debug(
      'init wechat',
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// 初始化GetX依赖
  await GetX.init();

  /// 崩溃反馈
  if (kReleaseMode) {
    SentryFlutter.init(
      (options) {
        options.dsn =
            'https://32984e6c498b442bb145b99689982e58@o316621.ingest.sentry.io/5781178';
      },
      appRunner: () => runScreenAdapterApp(const App()),
    );
  } else {
    runScreenAdapterApp(const App());
  }
}
