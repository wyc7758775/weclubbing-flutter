import 'package:military_training/commons/controllers/l10n_controller.dart';
import 'package:military_training/commons/controllers/theme_controller.dart';
import 'package:military_training/commons/get_x/get_x.dart';
import 'package:military_training/commons/get_x_routes/routes.dart';
import 'package:military_training/commons/l10n/l10n.dart';
import 'package:military_training/commons/router/observer.dart';
import 'package:military_training/commons/styles/colors.dart';
import 'package:military_training/constants/app_config.dart';
import 'package:military_training/constants/env.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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

  bool _init = false;

  /// 初始化状态
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);

    /// 初始化GetX依赖
    GetX.init().then((_) {
      setState(() {
        _init = true;
      });
    });
    DSColors().init(context);
  }

  @override
  Widget build(BuildContext context) {
    if (!_init) {
      return const SizedBox.shrink();
    }
    final _l10nController = Get.find<L10nController>();
    final _themeController = Get.find<ThemeController>();
    return WBTheme(
      child: DSTheme(
        data: DSThemeData.light(),
        builder: (context, transitionBuilder, navigatorObservers) {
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
              return _child;
            },
          );
        },
      ),
    );
  }
}
