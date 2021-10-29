// import 'package:screen_adapter/screen_adapter.dart';

import 'package:com_weclubbing_vicpalm/commons/controllers/l10n_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/controllers/theme_controller.dart';

// import 'package:com_weclubbing_vicpalm/commons/controllers/screen_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x_routes/routes.dart';
import 'package:com_weclubbing_vicpalm/commons/l10n/l10n.dart';
import 'package:com_weclubbing_vicpalm/commons/router/observer.dart';
// import 'package:com_weclubbing_vicpalm/commons/router/router.dart';

import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';
import 'package:com_weclubbing_vicpalm/widgets/screen_adapter/screen_adapter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// app
class App extends StatefulWidget {
  ///
  const App({Key? key}) : super(key: key);

  /// 创建状态
  @override
  _AppState createState() => _AppState();
}

class _AppState extends State<App> {
  /// 键
  final _key = UniqueKey();

  /// 路由
  final _appRouter = Pages();

  /// 设计稿适配
  // final _screenController = Get.find<ScreenController>();

  /// 国际化控制器
  final _l10nController = Get.find<L10nController>();

  final _themeController = Get.put(ThemeController());

  /// 主题控制器
  // final _themeController = Get.find<ThemeController>();

  /// 初始化状态
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  }

  @override
  Widget build(BuildContext context) {
    return DSTheme(
      data: DSThemeData.light(),
      builder: (context, transitionBuilder, navigatorObservers) {
        return Obx(() {
          return GetMaterialApp(
            key: _key,
            // debug
            debugShowCheckedModeBanner: Env().data.debugShowCheckedModeBanner,
            // debug
            debugShowMaterialGrid: Env().data.debugShowMaterialGrid,
            // 标题
            title: AppConfig.appName,
            // 初始绑定
            // initialBinding: AppBinding(),
            // 路由
            getPages: _appRouter.pages,
            // 国际化
            translations: L10NTranslations(),
            // 当前国际化语言
            locale: _l10nController.language.value.toLocale(),
            // 后备（回退）语言
            fallbackLocale: const Locale('zh', 'CN'),
            // // 主题模型
            // themeMode:
            //    _themeController.themeModel.value.customTheme.themeMode,
            // // 当前主题数据
            // theme:
            //    _themeController.themeModel.value.customTheme.themeData,
            theme: _themeController.themeData,
            navigatorObservers: [
              ...navigatorObservers,
              routerObserver,
            ],
            builder: (BuildContext context, Widget? child) {
              final Widget _child = transitionBuilder(context, child);
              return ScreenAdapterUtil.appBuilder(context, _child);
            },
          );
        });
      },
    );
  }
}
