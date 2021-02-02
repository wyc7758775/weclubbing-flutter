import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/constants/env.dart';

import 'package:weclubbing/routes/app/pages/app.dart';

/// app入口
Future<void> main() async {
  /// 初始化
  WidgetsFlutterBinding.ensureInitialized();

  /// 设备方向
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  /// 初始化环境
  Env.init();

  /// 初始化GetX依赖
  await GetX.init();

  /// 启动app
  runApp(App());
}
