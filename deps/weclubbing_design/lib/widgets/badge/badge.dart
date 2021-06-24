import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../text/text.dart';

part 'badge_theme.dart';

/// 徽标位置
enum DSBadgeAlign {
  ///
  topLeft,

  ///
  topRight,

  ///
  bottomLeft,

  ///
  bottomRight,
}

/// 徽标
class DSBadge extends StatelessWidget {
  /// 构造
  const DSBadge({
    Key? key,
    this.content = '',
    this.dot = false,
    this.max,
    this.color,
    this.showZero = true,
    this.align = DSBadgeAlign.topRight,
    this.alignment,
    this.offset,
    this.textStyle,
    this.contentWidget,
    this.child,
  }) : super(key: key);

  /// 徽标内容
  final String content;

  /// 徽标背景颜色
  final Color? color;

  /// 徽标背景颜色
  final bool dot;

  /// 最大值，超过最大值会显示 `{max}+`，仅当 content 为数字时有效
  final int? max;

  /// 当 content 为数字 0 时，是否展示徽标
  final bool showZero;

  /// 自定义徽标位置
  final DSBadgeAlign align;

  /// 徽标位置
  final Alignment? alignment;

  /// 徽标偏移
  final Offset? offset;

  /// 文本样式
  final TextStyle? textStyle;

  /// 自定义徽标内容
  final Widget? contentWidget;

  /// 徽标包裹的子元素
  final Widget? child;

  /// 是否有内容
  bool get _hasContent {
    if (contentWidget != null) {
      return true;
    }
    return content.isNotEmpty && (showZero || content.trim() != '0');
  }

  /// 根据位置获取偏移
  Alignment get _alignmentByAlign {
    Alignment? result = alignment;
    if (result == null) {
      switch (align) {
        case DSBadgeAlign.topLeft:
          result = Alignment.topLeft;
          break;
        case DSBadgeAlign.topRight:
          result = Alignment.topRight;
          break;
        case DSBadgeAlign.bottomLeft:
          result = Alignment.bottomLeft;
          break;
        case DSBadgeAlign.bottomRight:
          result = Alignment.bottomRight;
          break;
      }
    }
    return result;
  }

  /// 根据位置获取偏移
  Offset get _offsetByAlign {
    Offset? result = offset;
    if (result == null) {
      switch (align) {
        case DSBadgeAlign.topLeft:
          result = const Offset(-0.5, -0.5);
          break;
        case DSBadgeAlign.topRight:
          result = const Offset(0.5, -0.5);
          break;
        case DSBadgeAlign.bottomLeft:
          result = const Offset(-0.5, 0.5);
          break;
        case DSBadgeAlign.bottomRight:
          result = const Offset(0.5, 0.5);
          break;
      }
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final DSThemeData themeData = DSTheme.of(context);
    final DSBadgeThemeData badgeThemeData = DSBadgeTheme.of(context);
    final _content = _buildBadge(themeData, badgeThemeData);
    if (child != null) {
      return Stack(
        alignment: _alignmentByAlign,
        clipBehavior: Clip.none,
        children: <Widget>[
          child ?? const SizedBox.shrink(),
          FractionalTranslation(
            translation: _offsetByAlign,
            child: _content,
          ),
        ],
      );
    }
    return _content;
  }

  /// 构建内容
  Widget? _buildContent(
      DSThemeData themeData, DSBadgeThemeData badgeThemeData) {
    if (!dot && _hasContent) {
      if (contentWidget != null) {
        return contentWidget!;
      }
      String text = content;
      final double? contentNumber = double.tryParse(text);
      if (max != null && contentNumber != null && contentNumber > max!) {
        text = '$max+';
      }
      final _textStyle = (themeData.textThemeData.body ?? const TextStyle())
          .copyWith(
            color: badgeThemeData.badgeColor,
            fontSize: badgeThemeData.badgeFontSize,
          )
          .merge(textStyle);
      return DSText(data: text, textAlign: TextAlign.center, style: _textStyle);
    }
  }

  /// 构建徽标
  Widget _buildBadge(DSThemeData themeData, DSBadgeThemeData badgeThemeData) {
    if (_hasContent || dot) {
      return UnconstrainedBox(
        child: dot
            ? _buildDotBadge(themeData, badgeThemeData)
            : _buildContentBadge(themeData, badgeThemeData),
      );
    }
    return const SizedBox.shrink();
  }

  /// 构建点样式徽标
  Widget _buildDotBadge(
      DSThemeData themeData, DSBadgeThemeData badgeThemeData) {
    return Container(
      width: badgeThemeData.badgeDotSize,
      height: badgeThemeData.badgeDotSize,
      padding: badgeThemeData.badgePadding,
      decoration: BoxDecoration(
        color: color ?? badgeThemeData.badgeDotColor,
        borderRadius: BorderRadius.all(
          Radius.circular(badgeThemeData.badgeDotSize ?? 0),
        ),
      ),
    );
  }

  /// 构建内容
  Widget _buildContentBadge(
      DSThemeData themeData, DSBadgeThemeData badgeThemeData) {
    return Container(
      constraints: BoxConstraints(
        minWidth: badgeThemeData.badgeSize ?? 0,
        minHeight: badgeThemeData.badgeSize ?? 0,
      ),
      alignment: Alignment.center,
      clipBehavior: Clip.hardEdge,
      padding: badgeThemeData.badgePadding,
      decoration: BoxDecoration(
        color: color ?? badgeThemeData.badgeBackgroundColor,
        borderRadius: BorderRadius.all(
          Radius.circular(badgeThemeData.badgeBorderRadius ?? 999),
        ),
      ),
      child: _buildContent(themeData, badgeThemeData),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
        .add(DiagnosticsProperty<String>('content', content, defaultValue: ''));
    properties.add(DiagnosticsProperty<Color>('color', color));
    properties.add(DiagnosticsProperty<bool>('dot', dot, defaultValue: false));
    properties.add(DiagnosticsProperty<int>('max', max));
    properties.add(
        DiagnosticsProperty<bool>('showZero', showZero, defaultValue: true));
    properties.add(DiagnosticsProperty<DSBadgeAlign>('align', align,
        defaultValue: DSBadgeAlign.topRight));
    properties.add(DiagnosticsProperty<Alignment>('alignment', alignment,
        defaultValue: null));
    properties
        .add(DiagnosticsProperty<Offset>('offset', offset, defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>('textStyle', textStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Widget>('contentWidget', contentWidget,
        defaultValue: null));
    properties
        .add(DiagnosticsProperty<Widget>('child', child, defaultValue: null));
    super.debugFillProperties(properties);
  }
}
