import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/theme/theme_config.dart';

/// 主题继承
abstract class ExtendTheme<T> {
  /// 构造
  const ExtendTheme();

  /// 主题控制器
  ThemeController get controller => Get.find<ThemeController>();

  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value!.customTheme.themeConfig;

  /// 组件主题
  T? get componentTheme => themeConfig.components.keyValue<T>(T.toString());
}
