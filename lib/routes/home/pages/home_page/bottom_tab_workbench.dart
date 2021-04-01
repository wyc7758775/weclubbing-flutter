import 'package:flutter/material.dart';

import 'package:weclubbing/commons/controllers/l10n_controller.dart';
import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/l10n/l10n.dart';
import 'package:weclubbing/commons/models/language_model.dart';
import 'package:weclubbing/commons/theme/theme.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';

import 'package:weclubbing/routes/app/controllers/app_controller.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

import 'package:weclubbing/routes/sign/constants/page_keys.dart';
import 'package:weclubbing/routes/sign/controllers/sign_controller.dart';

import 'package:weclubbing/routes/user/controllers/user_controller.dart';

import 'package:weclubbing/routes/home/controllers/home_controller.dart';

/// 主页-工作台
class HomePageBottomTabWorkbench extends StatefulWidget {
  @override
  _HomePageBottomTabWorkbenchState createState() =>
      _HomePageBottomTabWorkbenchState();
}

///
class _HomePageBottomTabWorkbenchState extends State<HomePageBottomTabWorkbench>
    with AutomaticKeepAliveClientMixin {
  /// 国际化控制器
  final _l10nController = Get.find<L10nController>();

  /// 主题控制器
  final _themeController = Get.find<ThemeController>();

  /// app 控制器
  final _appController = Get.find<AppController>();

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 国际化 控制器
  final _l10n = Get.find<L10NTranslations>();

  /// 主页控制器
  final _homeController = Get.find<HomeController>();

  /// 跳转到组件示例
  void navigateToDesignWidgetExample() {
    Get.toNamed<dynamic>(DesignWidgetExamplePageKeys.designWidgetExample);
  }

  /// 跳转到登录页
  void navigateToSignIn() {
    Get.toNamed<dynamic>(SignPageKeys.signIn);
  }

  /// 改变语言
  void changeLanguage() {
    LanguageModel language;
    if (_l10nController.language.value!.locale == 'zh_CN') {
      language = _l10n.supports[1];
    } else {
      language = _l10n.supports[0];
    }
    _l10nController.setAppLanguage(language);
  }

  /// 改变主题
  void changeTheme() {
    final mode =
        _themeController.themeModel.value!.mode == CustomThemeMode.light
            ? CustomThemeMode.dart
            : CustomThemeMode.light;
    _themeController.setAppTheme(mode);
  }

  @override
  bool get wantKeepAlive => true;

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('home'.tr),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            DSButton(
              type: DSButtonType.primary,
              text: "DesignWidgetExample",
              onPress: navigateToDesignWidgetExample,
            ),
            Obx(
              () => DSButton(
                type: DSButtonType.primary,
                text: _signController.isSignIn &&
                        _userController.userInfo.value!.id != null
                    ? _userController.userInfo.value!.nickname
                    : 'go_to_sign_in'.tr,
                onPress: navigateToSignIn,
              ),
            ),
            Obx(
              () => DSButton(
                type: DSButtonType.primary,
                onPress: changeLanguage,
                text:
                    '${'language'.tr}${'(${_l10nController.language.value!.locale})'}',
              ),
            ),
            Obx(
              () => DSButton(
                type: DSButtonType.primary,
                text:
                    '${'theme'.tr}${'(${_themeController.themeModel.value!.mode == CustomThemeMode.light ? 'light' : 'dark'})'}',
                onPress: changeTheme,
              ),
            ),
            Obx(
              () => DSButton(
                type: DSButtonType.primary,
                text: 'ssdid: ${_appController.ssdid.value}',
                onPress: () {},
              ),
            ),
            Obx(
              () => DSButton(
                type: DSButtonType.primary,
                text: 'salt16: ${_appController.salt16.value}',
                onPress: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
