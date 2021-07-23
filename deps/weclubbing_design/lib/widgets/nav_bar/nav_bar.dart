import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/theme_2.dart';

import '../button/button.dart';
import '../icon/icon.dart';
import '../text/text.dart';

import 'sliver/widget.dart';

part 'nav_bar_theme.dart';

part 'sliver_nav_bar.dart';

/// 导航栏
class DSNavBar extends StatelessWidget implements PreferredSizeWidget {
  /// 构造
  const DSNavBar({
    Key? key,

    /// AppBar
    this.leading,
    this.automaticallyImplyLeading = false,
    this.title,
    this.actions,
    this.flexibleSpace,
    this.bottom,
    this.elevation = 0.0,
    this.shadowColor,
    this.shape,
    this.foregroundColor,
    this.brightness,
    this.iconTheme,
    this.actionsIconTheme,
    this.textTheme,
    this.primary = true,
    this.centerTitle = true,
    this.excludeHeaderSemantics = false,
    this.titleSpacing,
    this.toolbarOpacity = 1.0,
    this.bottomOpacity = 1.0,
    this.leadingWidth,
    this.backwardsCompatibility,
    this.toolbarTextStyle,
    this.titleTextStyle,
    this.systemOverlayStyle,

    /// custom
    this.showLeading = true,
    this.onLeadingPress,
    this.titleText = "",
    this.leadingButtonThemeData,
  }) : super(key: key);

  /// 左侧组件
  final Widget? leading;

  /// 是否自动添加左侧组件
  final bool automaticallyImplyLeading;

  /// 标题组件
  final Widget? title;

  /// 右侧组件
  final List<Widget>? actions;

  ///
  final Widget? flexibleSpace;

  ///
  final PreferredSizeWidget? bottom;

  /// 阴影
  final double? elevation;

  /// 阴影颜色
  final Color? shadowColor;

  /// 边框
  final ShapeBorder? shape;

  /// 前景颜色
  final Color? foregroundColor;

  /// 亮度
  final Brightness? brightness;

  /// 图标主题
  final IconThemeData? iconTheme;

  /// 右侧组件图标主题
  final IconThemeData? actionsIconTheme;

  /// 文字主题
  final TextTheme? textTheme;

  /// 跟随系统
  final bool primary;

  /// 标题是否居中
  final bool centerTitle;

  ///
  final bool excludeHeaderSemantics;

  /// 标题间距
  final double? titleSpacing;

  /// 透明度
  final double toolbarOpacity;

  ///
  final double bottomOpacity;

  ///
  @override
  Size get preferredSize => const Size.fromHeight(44);

  /// 左侧组件宽度
  final double? leadingWidth;

  ///
  final bool? backwardsCompatibility;

  /// 文字样式
  final TextStyle? toolbarTextStyle;

  /// 标题文字样式
  final TextStyle? titleTextStyle;

  /// 系统状态栏
  final SystemUiOverlayStyle? systemOverlayStyle;

  /// custom
  /// 是否显示左侧组件
  final bool showLeading;

  /// 左侧点击回调
  final VoidCallback? onLeadingPress;

  /// 标题
  final String? titleText;

  /// 左侧按钮主题
  final DSButtonThemeData? leadingButtonThemeData;

  @override
  Widget build(BuildContext context) {
    final themeData = DSTheme.of(context);
    final _navBarThemeData = DSNavBarTheme.of(context);
    final _titleTextStyle =
        (themeData.textThemeData.title1 ?? const TextStyle())
            .copyWith(
                fontSize: _navBarThemeData.navBarTitleFontSize,
                color: _navBarThemeData.navBarTitleTextColor)
            .merge(titleTextStyle);

    final _actions = actions != null && actions!.isNotEmpty
        ? [
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: actions!,
            ),
          ]
        : null;
    // print(title);
    // print(titleText);
    // return renderTitle(_titleTextStyle) ?? const SizedBox.shrink();
    return AppBar(
      leading: renderLeading(context, _navBarThemeData),
      automaticallyImplyLeading: automaticallyImplyLeading,
      title: renderTitle(_titleTextStyle),
      actions: _actions,
      flexibleSpace: flexibleSpace,
      bottom: bottom,
      elevation: elevation,
      shadowColor: shadowColor,
      shape: shape,
      backgroundColor: _navBarThemeData.navBarBackgroundColor,
      foregroundColor: foregroundColor,
      brightness: brightness,
      iconTheme: iconTheme,
      actionsIconTheme: actionsIconTheme,
      textTheme: textTheme,
      primary: primary,
      centerTitle: centerTitle,
      excludeHeaderSemantics: excludeHeaderSemantics,
      titleSpacing: titleSpacing,
      toolbarOpacity: toolbarOpacity,
      bottomOpacity: bottomOpacity,
      toolbarHeight: _navBarThemeData.navBarHeight,
      leadingWidth: leadingWidth,
      backwardsCompatibility: backwardsCompatibility,
      toolbarTextStyle: _titleTextStyle,
      titleTextStyle: _titleTextStyle,
      systemOverlayStyle: systemOverlayStyle,
    );
  }

  /// 左侧点击回调
  void handleLeadingPress(BuildContext context) {
    if (onLeadingPress != null) {
      onLeadingPress!();
      return;
    }
    final ModalRoute<dynamic>? parentRoute = ModalRoute.of(context);
    final bool canPop = parentRoute?.canPop ?? false;
    if (canPop) {
      Navigator.maybePop(context);
    }
  }

  /// 左侧按钮
  Widget? renderLeading(
      BuildContext context, DSNavBarThemeData navBarThemeData) {
    if (!showLeading) {
      return null;
    }
    if (leading != null) {
      return leading;
    }
    final buttonThemeData = const DSButtonThemeData(
      buttonNormalTypeBackgroundColor: Colors.transparent,
      buttonNormalTypeHighlightColor: Colors.transparent,
      buttonNormalTypeColor: Colors.transparent,
      buttonSmallSizePaddingHorizontal: 0,
      buttonSmallSizePaddingVertical: 0,
    ).merge(leadingButtonThemeData);
    return DSButtonTheme(
      data: buttonThemeData,
      child: DSButton(
        size: DSButtonSize.small,
        onPress: () => handleLeadingPress(context),
        children: [
          DSIcon(
            icon: DSIcons.arrowLeft,
            size: navBarThemeData.navBarLeadingIconSize,
            color: navBarThemeData.navBarLeadingIconColor,
          ),
        ],
      ),
    );
  }

  /// 标题
  Widget? renderTitle(TextStyle style) {
    if (title != null) {
      return title;
    }
    if (titleText != null) {
      return DSText(data: titleText, style: style);
    }
  }
}
