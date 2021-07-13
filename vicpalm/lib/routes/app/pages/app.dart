import 'package:com_weclubbing_vicpalm/commons/controllers/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// import '../../../../deps/weclubbing_design/lib/controllers/theme_controller.dart';

import 'package:screen_adapter/screen_adapter.dart';

import 'package:com_weclubbing_vicpalm/commons/controllers/l10n_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/controllers/screen_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/l10n/l10n.dart';
import 'package:com_weclubbing_vicpalm/commons/router/router.dart';

import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// app
class App extends StatefulWidget {
  /// 键
  final _key = UniqueKey();

  /// 路由
  final _appRouter = AppRouter();

  /// 设计稿适配
  final _screenController = Get.find<ScreenController>();

  /// 国际化控制器
  final _l10nController = Get.find<L10nController>();

  final _themeController = Get.put(ThemeController());

  /// 主题控制器
  // final _themeController = Get.find<ThemeController>();

  /// 创建状态
  @override
  _AppState createState() => _AppState();
}

class _AppState extends State<App> {
  @override

  /// 初始化状态
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIOverlays(
      [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  }

  @override
  Widget build(BuildContext context) {
    return ScreenAdapterWidget(
      screenAdapterDesignSize:
          widget._screenController.screenAdapterDesignSize.value,
      builder: (
        BuildContext context,
        BoxConstraints constraints,
        Orientation orientation,
      ) {
        /// 刷新
        widget._screenController.flush();
        // widget._themeController.flush();
        // return DSTheme(
        //   data: DSThemeData.light(),
        //   builder: (context, transitionBuilder, navigatorObservers) {
        //     return GetMaterialApp(
        //       key: widget._key,
        //       // debug
        //       debugShowCheckedModeBanner: Env().data.debugShowCheckedModeBanner,
        //       // debug
        //       debugShowMaterialGrid: Env().data.debugShowMaterialGrid,
        //       // 标题
        //       title: AppConfig.appName,
        //       // 初始绑定
        //       // initialBinding: AppBinding(),
        //       // 路由
        //       getPages: widget._appRouter.pages,
        //       // 国际化
        //       translations: L10NTranslations(),
        //       // 当前国际化语言
        //       locale: widget._l10nController.language.value.toLocale(),
        //       // 后备（回退）语言
        //       fallbackLocale: const Locale('zh', 'CN'),
        //       // // 主题模型
        //       // themeMode:
        //       //     widget._themeController.themeModel.value.customTheme.themeMode,
        //       // // 当前主题数据
        //       // theme:
        //       //     widget._themeController.themeModel.value.customTheme.themeData,
        //       theme: widget._themeController.themeData,
        //       navigatorObservers: [
        //         ...navigatorObservers,
        //       ],
        //       builder: (BuildContext context, Widget? child) {
        //         final Widget _child = transitionBuilder(context, child);
        //         return _child;
        //       },
        //     );
        //   },
        // );
          return DSTheme(
            data: DSThemeData.light(),
            builder: (context, transitionBuilder, navigatorObservers) {
              return Obx((){

                return GetMaterialApp(
                  key: widget._key,
                  // debug
                  debugShowCheckedModeBanner: Env().data.debugShowCheckedModeBanner,
                  // debug
                  debugShowMaterialGrid: Env().data.debugShowMaterialGrid,
                  // 标题
                  title: AppConfig.appName,
                  // 初始绑定
                  // initialBinding: AppBinding(),
                  // 路由
                  getPages: widget._appRouter.pages,
                  // 国际化
                  translations: L10NTranslations(),
                  // 当前国际化语言
                  locale: widget._l10nController.language.value.toLocale(),
                  // 后备（回退）语言
                  fallbackLocale: const Locale('zh', 'CN'),
                  // // 主题模型
                  // themeMode:
                  //     widget._themeController.themeModel.value.customTheme.themeMode,
                  // // 当前主题数据
                  // theme:
                  //     widget._themeController.themeModel.value.customTheme.themeData,
                  theme: widget._themeController.themeData,
                  navigatorObservers: [
                    ...navigatorObservers,
                  ],
                  builder: (BuildContext context, Widget? child) {
                    final Widget _child = transitionBuilder(context, child);
                    return _child;
                  },
                );

              });
            },
          );
      },
    );
  }
}
