import 'package:flutter/material.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/l10n/l10n.dart';
import 'package:weclubbing/commons/router/router.dart';
import 'package:weclubbing/commons/theme/theme.dart';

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
      debugShowCheckedModeBanner: Env.data.debugShowCheckedModeBanner,
      debugShowMaterialGrid: Env.data.debugShowMaterialGrid,
      title: AppConfig.appName,

      initialBinding: AppBinding(),
      getPages: _appRouter.pages,
      translations: L10NTranslations(),

      // ui.window.locale,
      locale: _appController.language.value.toLocale(),
      fallbackLocale: const Locale('zh', 'CN'),

      themeMode: _appController.theme.value.mode,
      theme: getThemeDataFromThemeMode(_appController.theme.value.mode),

      // theme: ,
    );
  }
}
