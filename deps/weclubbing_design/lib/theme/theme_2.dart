// ignore_for_file: constant_identifier_names

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/collapse/collapse_theme.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';
import 'package:weclubbing_design/widgets/index_bar/index_bar_theme.dart';
import 'package:weclubbing_design/widgets/notice_bar/notice_bar_theme.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_design/widgets/sidebar/sidebar_theme.dart';
import 'package:weclubbing_design/widgets/stepper/stepper_theme.dart';
import 'package:weclubbing_design/widgets/tab_bar/tab_bar_theme.dart';
import 'package:weclubbing_design/widgets/tab_view/tab_view_theme.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

import '../widgets/action_sheet/action_sheet.dart';
import '../widgets/badge/badge.dart';
import '../widgets/bubble/bubble.dart';
import '../widgets/button/button.dart';
import '../widgets/cell/cell.dart';
import '../widgets/cell/cell_group.dart';
import '../widgets/color_scheme/color_scheme.dart';
import '../widgets/dialog/dialog.dart';
import '../widgets/divider/divider.dart';
import '../widgets/grid/grid.dart';
import '../widgets/icon/icon.dart';
import '../widgets/image/image.dart';
import '../widgets/loading/loading.dart';
import '../widgets/nav_bar/nav_bar.dart';
import '../widgets/overlay/overlay.dart';
import '../widgets/picker/picker.dart';
import '../widgets/popover/popover.dart';
import '../widgets/slider/slider.dart';
import '../widgets/switch/switch.dart';
import '../widgets/text/text.dart';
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
    required this.data,
    required this.builder,
  }) : super(key: key);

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
    /// 初始化本地缓存
    MMKVStorage();

    /// 初始化遮罩
    final transitionBuilder = DSOverlayInit();
    return _InheritedTheme(
      theme: this,
      child: builder(
        context,
        transitionBuilder,
        [
          DSOverlayNavigatorObserver(),
        ],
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

// ///
// class DSThemeDataTween extends Tween<DSThemeData> {
//   ///
//   DSThemeDataTween({DSThemeData? begin, DSThemeData? end})
//       : super(begin: begin, end: end);
//
//   @override
//   DSThemeData lerp(double t) => DSThemeData.lerp(begin!, end!, t);
// }
//
// ///
// class AnimatedTheme extends ImplicitlyAnimatedWidget {
//   ///
//   const AnimatedTheme({
//     Key? key,
//     required this.data,
//     Curve curve = Curves.linear,
//     Duration duration = DSThemeAnimationDuration,
//     VoidCallback? onEnd,
//     required this.child,
//   }) : super(key: key, curve: curve, duration: duration, onEnd: onEnd);
//
//   ///
//   final DSThemeData data;
//
//   ///
//   final Widget child;
//
//   @override
//   _AnimatedThemeState createState() => _AnimatedThemeState();
// }
//
// class _AnimatedThemeState extends AnimatedWidgetBaseState<AnimatedTheme> {
//   DSThemeDataTween? _data;
//
//   @override
//   void forEachTween(TweenVisitor<dynamic> visitor) {
//     // TODO(ianh): Use constructor tear-offs when it becomes possible, https://github.com/dart-lang/sdk/issues/10659
//     _data = visitor(_data, widget.data,
//             (dynamic value) => DSThemeDataTween(begin: value as DSThemeData))!
//         as DSThemeDataTween;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return DSTheme(
//       data: _data!.evaluate(animation),
//       child: widget.child,
//     );
//   }
//
//   @override
//   void debugFillProperties(DiagnosticPropertiesBuilder description) {
//     super.debugFillProperties(description);
//     description.add(DiagnosticsProperty<DSThemeDataTween>('data', _data,
//         showName: false, defaultValue: null));
//   }
// }
