import 'package:com_weclubbing_vicpalm/commons/controllers/l10n_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/controllers/theme_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x_routes/routes.dart';
import 'package:com_weclubbing_vicpalm/commons/l10n/l10n.dart';
import 'package:com_weclubbing_vicpalm/commons/router/observer.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/not_find.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/widgets/auto_hide_keyboard/auto_hide_keyboard.dart';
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
            initialRoute: HomePageKeys.home,
            unknownRoute: GetPage<void>(
              name: BasePageKeys.notFind,
              page: () => const NotFindPage(),
              popGesture: true,
              transition: Transition.cupertino,
              maintainState: true,
              opaque: true,
              fullscreenDialog: false,
            ),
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
              autoHideKeyboardRouteObserver,
            ],
            useInheritedMediaQuery: true,
            builder: (BuildContext context, Widget? child) {
              return transitionBuilder(context, child);
            },
          );
        },
      ),
    );
  }
}
