import 'package:flutter/material.dart';

import 'package:get_x_route/get_x_route.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/l10n/l10n.dart';
import 'package:weclubbing/commons/models/language_model.dart';
import 'package:weclubbing/commons/models/theme_model.dart';

import 'package:weclubbing/routes/app/controllers/app_controller.dart';

import 'package:weclubbing/routes/sign/constants/page_keys.dart';
import 'package:weclubbing/routes/sign/controllers/sign_controller.dart';

import 'package:weclubbing/routes/user/controllers/user_controller.dart';

import 'package:weclubbing/routes/home/bindings/home_binding.dart';
import 'package:weclubbing/routes/home/constants/page_keys.dart';
import 'package:weclubbing/routes/home/controllers/home_controller.dart';

/// 主页界面
@GetXRouteGetPage(name: HomePageKeys.home, binding: HomeBinding)
class HomePage extends GetView<HomeController> {
  /// app 控制器
  final _appController = Get.find<AppController>();

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 国际化 控制器
  final _l10n = Get.find<L10NTranslations>();

  /// 跳转到登录页
  void navigateToSignIn() {
    Get.toNamed<dynamic>(SignPageKeys.signIn);
  }

  /// 改变语言
  void changeLanguage() {
    LanguageModel language;
    if (_appController.language.value.locale == 'zh_CN') {
      language = _l10n.supports[1];
    } else {
      language = _l10n.supports[0];
    }
    _appController.setAppLanguage(language);
  }

  /// 改变主题
  void changeTheme() {
    if (_appController.theme.value.mode == ThemeMode.light) {
      _appController.setAppTheme(const ThemeModel(mode: ThemeMode.dark));
    } else {
      _appController.setAppTheme(const ThemeModel(mode: ThemeMode.light));
    }
  }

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
            RaisedButton(
              onPressed: navigateToSignIn,
              child: Obx(
                () => Text(
                  _signController.isSignIn &&
                          _userController.userInfo.value.id != null
                      ? _userController.userInfo.value.nickname
                      : 'go_to_sign_in'.tr,
                ),
              ),
            ),
            RaisedButton(
                onPressed: changeLanguage,
                child: Obx(
                  () => Text(
                    '${'language'.tr}${'(${_appController.language.value.locale})'}',
                  ),
                )),
            RaisedButton(
              onPressed: changeTheme,
              child: Obx(() => Text(
                    '${'theme'.tr}${'(${_appController.theme.value.mode == ThemeMode.light ? 'light' : 'dark'})'}',
                  )),
            ),
            RaisedButton(
              onPressed: () {},
              child: Obx(() => Text('ssdid: ${_appController.ssdid.value}')),
            ),
            RaisedButton(
              onPressed: () {},
              child: Obx(() => Text('salt16: ${_appController.salt16.value}')),
            ),
          ],
        ),
      ),
    );
  }
}
