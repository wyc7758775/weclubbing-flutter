import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:military_training/commons/logger/logger.dart';
import 'package:military_training/routes/app/pages/app.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// app入口
Future<void> run() async {
  /// 初始化
  WBAdapterBinding.ensureInitialized();

  /// 设备方向，强制竖屏
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  try {
    AliyunOssClient().enableLog();
    AliyunOssClient().init(
      const AliyunOssInitRequest(
        serverUrl: 'https://test.vicpalm.com/weclubbing/remote/oss/sts/url',
        endpoint: 'https://oss-cn-shenzhen.aliyuncs.com',
      ),
    );
  } catch (error, stackTrace) {
    Logger().debug(
      'init aliyun oss',
      error: error,
      stackTrace: stackTrace,
    );
  }

  // 初始化缓存
  try {
    String cryptKey = 'military_training_storage';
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

  runWBAdapterApp(const App());
}
