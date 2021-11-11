library weclubbing_theme;

import 'dart:async';
import 'dart:collection';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

part 'adapter.dart';

part 'adapter_binding.dart';

part 'adapter_common.dart';

part 'adapter_widget.dart';

part 'color_scheme.dart';

part 'helper.dart';

part 'size.dart';

part 'theme_data.dart';

part 'typography.dart';

/// 默认动画时间
const Duration wbThemeAnimationDuration = Duration(milliseconds: 200);

/// 自定义主题
class WBTheme extends StatelessWidget {
  /// 默认主题
  static final _defaultTheme = WBThemeData.light();

  /// 上下文主题数据
  static WBThemeData of(BuildContext context) {
    final inheritedTheme =
        context.dependOnInheritedWidgetOfExactType<_InheritedTheme>();
    return inheritedTheme?.theme.data ?? _defaultTheme;
  }

  /// 构造
  const WBTheme({
    Key? key,
    this.data,
    this.design,
    this.autoTextSize = true,
    required this.child,
  }) : super(key: key);

  /// 自定义主题数据
  final WBThemeData? data;

  /// 设计稿尺寸(pt/dp)
  final WBDesign? design;

  /// 是否随系统字体大小
  final bool autoTextSize;

  /// 子元素
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return WBAdapterWidget(
      design: design,
      autoTextSize: autoTextSize,
      child: _InheritedTheme(
        theme: this,
        child: child,
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<WBThemeData>('data', data,
        showName: false, level: DiagnosticLevel.debug));
    properties.add(DiagnosticsProperty<WBDesign>('design', design,
        showName: false, level: DiagnosticLevel.debug));
    properties.add(DiagnosticsProperty<bool>('autoTextSize', autoTextSize,
        showName: false, level: DiagnosticLevel.debug));
  }
}

class _InheritedTheme extends InheritedTheme {
  const _InheritedTheme({
    Key? key,
    required this.theme,
    required Widget child,
  }) : super(key: key, child: child);

  final WBTheme theme;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return WBTheme(data: theme.data, child: child);
  }

  @override
  bool updateShouldNotify(_InheritedTheme old) =>
      theme.data != old.theme.data ||
      theme.design != old.theme.design ||
      theme.autoTextSize != old.theme.autoTextSize;
}
