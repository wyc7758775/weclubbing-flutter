// ignore_for_file: constant_identifier_names

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import '../widgets/action_sheet/action_sheet.dart';
import '../widgets/badge/badge.dart';
import '../widgets/bubble/bubble.dart';
import '../widgets/button/button.dart';
import '../widgets/cell/cell.dart';
import '../widgets/cell/cell_group.dart';
import '../widgets/collapse/collapse_theme.dart';
import '../widgets/color_scheme/color_scheme.dart';
import '../widgets/dialog/dialog.dart';
import '../widgets/divider/divider.dart';
import '../widgets/dropdown_menu/dropdown_menu.dart';
import '../widgets/field/field_theme.dart';
import '../widgets/grid/grid.dart';
import '../widgets/image/image.dart';
import '../widgets/index_bar/index_bar_theme.dart';
import '../widgets/loading/loading.dart';
import '../widgets/nav_bar/nav_bar.dart';
import '../widgets/notice_bar/notice_bar.dart';
import '../widgets/overlay/overlay.dart';
import '../widgets/password_input/password_input.dart';
import '../widgets/picker/picker.dart';
import '../widgets/popover/popover.dart';
import '../widgets/search/search_theme.dart';
import '../widgets/sidebar/sidebar_theme.dart';
import '../widgets/slider/slider.dart';
import '../widgets/stepper/stepper_theme.dart';
import '../widgets/switch/switch.dart';
import '../widgets/tabs/tabs.dart';
import '../widgets/tag/tag_theme.dart';
import '../widgets/toast/toast.dart';
import '../widgets/touchable/touchable.dart';
import '../widgets/uploader/uploader.dart';

part 'theme_data.dart';

/// 默认动画时间
const Duration DSThemeAnimationDuration = Duration(milliseconds: 200);

/// 自定义主题构建
typedef DSThemeBuilder = Widget Function(
  BuildContext context,
  TransitionBuilder transitionBuilder,
  List<NavigatorObserver> navigatorObservers,
);

/// 自定义主题
class DSTheme extends StatelessWidget {
  /// 构造
  const DSTheme({
    Key? key,

    /// [WBTheme]
    this.wbThemedata,
    this.design,
    this.autoTextSize = true,
    this.onAdapterChange,

    /// [DSTheme]
    required this.data,
    required this.builder,
  }) : super(key: key);

  /// [WBTheme]

  /// 自定义主题数据
  final WBThemeData? wbThemedata;

  /// 设计稿尺寸(pt/dp)
  final WBDesign? design;

  /// 是否随系统字体大小
  final bool autoTextSize;

  /// 适配器变化
  final VoidCallback? onAdapterChange;

  /// [DSTheme]

  /// 自定义主题数据
  final DSThemeData data;

  /// 构建
  final DSThemeBuilder builder;

  /// 回退主题数据
  static final DSThemeData _kFallbackTheme = DSThemeData.fallback();

  /// 上下文主题数据
  static DSThemeData of(BuildContext context) {
    final _InheritedTheme? inheritedTheme =
        context.dependOnInheritedWidgetOfExactType<_InheritedTheme>();
    return inheritedTheme?.theme.data ?? _kFallbackTheme;
  }

  @override
  Widget build(BuildContext context) {
    // 初始化遮罩
    final transitionBuilder = DSOverlayInit();
    return WBTheme(
      data: wbThemedata,
      design: design,
      autoTextSize: autoTextSize,
      onAdapterChange: onAdapterChange,
      child: _InheritedTheme(
        theme: this,
        child: builder(
          context,
          transitionBuilder,
          [
            DSOverlayNavigatorObserver(),
          ],
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
        .add(DiagnosticsProperty<DSThemeData>('data', data, showName: false));
  }
}

class _InheritedTheme extends InheritedTheme {
  const _InheritedTheme({
    Key? key,
    required this.theme,
    required Widget child,
  }) : super(key: key, child: child);

  final DSTheme theme;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSTheme(data: theme.data, builder: (_, __, ___) => child);
  }

  @override
  bool updateShouldNotify(_InheritedTheme old) => theme.data != old.theme.data;
}
