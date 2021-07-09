// import 'package:flutter/material.dart';
//
// import 'package:com_weclubbing_vicpalm/commons/controllers/l10n_controller.dart';
// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/commons/l10n/l10n.dart';
// import 'package:com_weclubbing_vicpalm/commons/models/language_model.dart';
//
// import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
//
// import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
//
// import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
//
// import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
//
// /// 主页-工作台
// class HomePageBottomTabWorkbench extends StatefulWidget {
//   @override
//   _HomePageBottomTabWorkbenchState createState() =>
//       _HomePageBottomTabWorkbenchState();
// }
//
// ///
// class _HomePageBottomTabWorkbenchState extends State<HomePageBottomTabWorkbench>
//     with AutomaticKeepAliveClientMixin {
//   /// 国际化控制器
//   final _l10nController = Get.find<L10nController>();
//
//   /// 主题控制器
//   // final _themeController = Get.find<ThemeController>();
//
//   /// app 控制器
//   final _appController = Get.find<AppController>();
//
//   /// 登录控制器
//   final _signController = Get.find<SignController>();
//
//   /// 用户控制器
//   final _userController = Get.find<UserController>();
//
//   /// 国际化 控制器
//   final _l10n = Get.find<L10NTranslations>();
//
//   /// 主页控制器
//   final _homeController = Get.find<HomeController>();
//
//   /// 跳转到登录页
//   void navigateToSignIn() {
//     Get.toNamed<dynamic>(SignPageKeys.signIn);
//   }
//
//   /// 改变语言
//   void changeLanguage() {
//     LanguageModel language;
//     if (_l10nController.language.value.locale == 'zh_CN') {
//       language = _l10n.supports[1];
//     } else {
//       language = _l10n.supports[0];
//     }
//     _l10nController.setAppLanguage(language);
//   }
//
//   /// 改变主题
//   // void changeTheme() {
//   //   final mode = _themeController.themeModel.value.mode == CustomThemeMode.light
//   //       ? CustomThemeMode.dart
//   //       : CustomThemeMode.light;
//   //   _themeController.setAppTheme(mode);
//   // }
//
//   @override
//   bool get wantKeepAlive => true;
//
//   /// 构建渲染
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('home'.tr),
//       ),
//       body: const Center(
//           // child: Column(
//           //   mainAxisAlignment: MainAxisAlignment.center,
//           //   children: <Widget>[
//           //     DSButton(
//           //       type: DSButtonType.primary,
//           //       text: 'design_widget_example'.tr,
//           //       onPress: navigateToDesignWidgetExample,
//           //     ),
//           //     Obx(
//           //       () => DSButton(
//           //         type: DSButtonType.primary,
//           //         text: _signController.isSignIn &&
//           //                 _userController.userInfo.value.id != null
//           //             ? _userController.userInfo.value.nickname
//           //             : 'go_to_sign_in'.tr,
//           //         onPress: navigateToSignIn,
//           //       ),
//           //     ),
//           //     Obx(
//           //       () => DSButton(
//           //         type: DSButtonType.primary,
//           //         onPress: changeLanguage,
//           //         text:
//           //             '${'language'.tr}${'(${_l10nController.language.value.locale})'}',
//           //       ),
//           //     ),
//           //     Obx(
//           //       () => DSButton(
//           //         type: DSButtonType.primary,
//           //         text:
//           //             '${'theme'.tr}${'(${_themeController.themeModel.value.mode == CustomThemeMode.light ? 'light' : 'dark'})'}',
//           //         onPress: changeTheme,
//           //       ),
//           //     ),
//           //     Obx(
//           //       () => DSTextView(
//           //         text: 'ssdid: ${_appController.ssdid.value}',
//           //       ),
//           //     ),
//           //     Obx(
//           //       () => DSTextView(
//           //         text: 'salt16: ${_appController.salt16.value}',
//           //       ),
//           //     ),
//           //   ],
//           // ),
//           ),
//     );
//   }
// }
