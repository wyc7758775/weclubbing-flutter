import 'package:flutter/material.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/l10n/l10n.dart';
import 'package:weclubbing/commons/router/router.dart';

import 'package:weclubbing/constants/app_config.dart';
import 'package:weclubbing/constants/env.dart';

import 'package:weclubbing/routes/app/bindings/app_binding.dart';
import 'package:weclubbing/routes/app/controllers/app_controller.dart';

/// app
class App extends StatelessWidget {
  /// 路由
  final _appRouter = AppRouter();

  /// 控制器
  final _appController = Get.find<AppController>();

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // debug
      debugShowCheckedModeBanner: Env.data.debugShowCheckedModeBanner,
      // debug
      debugShowMaterialGrid: Env.data.debugShowMaterialGrid,
      // 标题
      title: AppConfig.appName,
      // 初始绑定
      initialBinding: AppBinding(),
      // 路由
      getPages: _appRouter.pages,
      // 国际化
      translations: L10NTranslations(),
      // 当前国际化语言
      locale: _appController.language.value.toLocale(),
      // 后备（回退）语言
      fallbackLocale: const Locale('zh', 'CN'),
      // 主题模型
      themeMode: _appController.theme.value.appTheme.themeMode,
      // 当前主题数据
      theme: _appController.theme.value.appTheme.themeData,
    );
  }
}
