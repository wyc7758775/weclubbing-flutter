import 'package:weclubbing/design_widgets/checkbox/checkbox_group_theme.dart';
import 'package:weclubbing/design_widgets/checkbox/checkbox_theme.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/radio/radio_group_theme.dart';
import 'package:weclubbing/design_widgets/radio/radio_theme.dart';
import 'package:weclubbing/design_widgets/rate/rate_theme.dart';
import 'package:weclubbing/design_widgets/slider/slider_theme.dart';
import 'package:weclubbing/design_widgets/toast/toast_theme.dart';

/// 设计规范-组件规范
class ThemeComponents {
  /// 构造
  ThemeComponents({
    /// Basic Components(基础组件)
    required this.buttonTheme,
    required this.cellGroupTheme,
    required this.cellTheme,
    required this.iconTheme,
    required this.imageTheme,

    /// Form Components(表单组件)

    /// Action Components(反馈组件)
    required this.loadingTheme,

    /// Display Components(展示组件)
    required this.dividerTheme,

    /// Navigation Components(导航组件)

    required this.toastTheme,
    required this.radioTheme,
    required this.radioGroupTheme,
    required this.checkboxTheme,
    required this.checkboxGroupTheme,
    required this.sliderTheme,
    required this.rateTheme,
  });

  /// Basic Components(基础组件)

  /// 按钮规范
  final DSButtonTheme buttonTheme;

  /// 单元格组规范
  final DSCellGroupTheme cellGroupTheme;

  /// 单元格规范
  final DSCellTheme cellTheme;

  /// 图标规范
  final DSIconTheme iconTheme;

  /// 图片规范
  final DSImageTheme imageTheme;

  /// Form Components(表单组件)

  /// Action Components(反馈组件)

  final DSLoadingTheme loadingTheme;

  /// Display Components(展示组件)

  /// 分割线规范
  final DSDividerTheme dividerTheme;

  /// Navigation Components(导航组件)

  /// 单选框规范
  ///toast规范
  final DSToastTheme toastTheme;

  ///单选框规范
  final DSRadioTheme radioTheme;

  /// 单选框组规范
  final DSRadioGroupTheme radioGroupTheme;

  /// 多选框规范
  final DSCheckboxTheme checkboxTheme;

  /// 多选框组规范
  final DSCheckboxGroupTheme checkboxGroupTheme;

  /// slider规范
  final DSSliderTheme sliderTheme;

  /// rate规范
  final DSRateTheme rateTheme;

  /// 属性值
  T? keyValue<T>(String key) {
    final map = toMap();
    if (map.containsKey(key) && map[key] is T) {
      return map[key] as T;
    }
    return null;
  }

  /// 序列化
  Map<String, dynamic> toMap() => <String, dynamic>{
        /// Basic Components(基础组件)
        "DSButtonTheme": buttonTheme,
        "DSCellGroupTheme": cellGroupTheme,
        "DSCellTheme": cellTheme,
        "DSIconTheme": iconTheme,
        "DSImageTheme": imageTheme,

        /// Form Components(表单组件)

        /// Action Components(反馈组件)
        "DSLoadingTheme": loadingTheme,

        /// Display Components(展示组件)
        "DSDividerTheme": dividerTheme,

        /// Navigation Components(导航组件)

        "DSRadioTheme": radioTheme,
        "DSSliderTheme": sliderTheme,
        "DSRateTheme": rateTheme,
        "DSRadioGroupTheme": radioGroupTheme,
        "DSCheckboxTheme": checkboxTheme,
        "DSCheckboxGroupTheme": checkboxGroupTheme,
        "DSToastTheme": toastTheme,
      };
}
