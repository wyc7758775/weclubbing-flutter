library weclubbing_theme;

import 'dart:async';
import 'dart:collection';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

part 'adapter.dart';

part 'adapter_binding.dart';

part 'color_scheme.dart';

part 'common.dart';

part 'helper.dart';

part 'size.dart';

part 'theme_data.dart';

part 'typography.dart';

/// 默认动画时间
const Duration wbThemeAnimationDuration = Duration(milliseconds: 200);

/// 自定义主题
class WBTheme extends StatelessWidget {
  /// 默认主题
  static WBThemeData _defaultTheme = WBThemeData.light();

  /// 默认主题
  WBThemeData get defaultTheme => _defaultTheme;

  /// 默认主题
  void setDefaultTheme(WBThemeData value) => _defaultTheme = value;

  /// 上下文主题数据
  static WBThemeData of(BuildContext context) {
    final inheritedTheme =
        context.dependOnInheritedWidgetOfExactType<_InheritedTheme>();
    return inheritedTheme?.theme.data ?? _defaultTheme;
  }

  /// 默认适配器
  static WBAdapter _defaultAdapter = WBAdapter();

  /// 构造
  const WBTheme({
    Key? key,
    this.data,
    this.design,
    this.autoTextSize = true,
    this.onAdapterChange,
    required this.child,
  }) : super(key: key);

  /// 自定义主题数据
  final WBThemeData? data;

  /// 设计稿尺寸(pt/dp)
  final WBDesign? design;

  /// 是否随系统字体大小
  final bool autoTextSize;

  /// 适配器变化
  final VoidCallback? onAdapterChange;

  /// 子元素
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final _mediaQueryData = MediaQuery.maybeOf(context);
    if (_mediaQueryData != null) {
      return MediaQuery(
        data: _mediaQueryData,
        child: _buildContent(),
      );
    }
    return MediaQuery.fromWindow(
      child: _buildContent(),
    );
  }

  Widget _buildContent() {
    return LayoutBuilder(
      builder: (_, __) {
        return OrientationBuilder(
          builder: (context, orientation) {
            // 新的适配器
            final _adapter = WBAdapter.init(
              context,
              orientation,
              design: design,
            );

            // 适配器变化
            if (_defaultAdapter != _adapter) {
              _defaultAdapter = _adapter;
              // 适配器回调
              onAdapterChange?.call();
              // 无主题时出现设置默认主题
              if (data == null) {
                setDefaultTheme(WBThemeData.light());
              }
            }

            EdgeInsets viewInsets = MediaQuery.of(context).viewInsets;
            EdgeInsets padding = MediaQuery.of(context).padding;
            EdgeInsets viewPadding = MediaQuery.of(context).viewPadding;
            final adapterTextScaleFactor =
                autoTextSize ? MediaQuery.of(context).textScaleFactor : 1.0;
            final adapterViewInsets = EdgeInsets.fromLTRB(
              viewInsets.left,
              _adapter.getRealSize(viewInsets.top),
              viewInsets.right,
              _adapter.getRealSize(viewInsets.bottom),
            );
            final adapterPadding = EdgeInsets.fromLTRB(
              padding.left,
              _adapter.getRealSize(padding.top),
              padding.right,
              _adapter.getRealSize(padding.bottom),
            );
            final adapterViewPadding = EdgeInsets.fromLTRB(
              viewPadding.left,
              _adapter.getRealSize(viewPadding.top),
              viewPadding.right,
              _adapter.getRealSize(viewPadding.bottom),
            );
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                size: WBAdapter().adaptScreenSize,
                devicePixelRatio: WBAdapter().adaptScreenDevicePixelRatio,
                textScaleFactor: adapterTextScaleFactor,
                viewInsets: adapterViewInsets,
                padding: adapterPadding,
                viewPadding: adapterViewPadding,
              ),
              child: _InheritedTheme(
                theme: this,
                child: child,
              ),
            );
          },
        );
      },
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
      old.theme.defaultTheme != theme.defaultTheme ||
      theme.data != old.theme.data ||
      theme.design != old.theme.design ||
      theme.autoTextSize != old.theme.autoTextSize;
}
