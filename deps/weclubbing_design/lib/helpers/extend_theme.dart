import 'package:get/get.dart';

import '../controllers/theme_controller.dart';

import '../theme/theme_config.dart';

/// 主题继承
abstract class ExtendTheme<T> {
  /// 构造
  const ExtendTheme();

  /// 主题控制器
  ThemeController get controller => Get.find<ThemeController>();

  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value.customTheme.themeConfig;

  /// 组件主题
  T get componentTheme => themeConfig.components.keyValue<T>(T.toString());
}

/// 主题继承
mixin ExtendThemeMixin<T> {
  /// 主题控制器
  ThemeController get controller => Get.find<ThemeController>();

  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value.customTheme.themeConfig;

  /// 组件主题
  T get componentTheme => themeConfig.components.keyValue<T>(T.toString());
}
