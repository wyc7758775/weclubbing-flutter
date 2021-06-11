import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../helpers/helpers.dart';

import '../icon/icon.dart';
import '../text/text.dart';
import '../touchable/touchable.dart';

part 'nav_bar_theme.dart';

part 'nav_bar_styles.dart';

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
    this.backgroundColor,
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
    this.toolbarHeight,
    this.leadingWidth,
    this.backwardsCompatibility,
    this.toolbarTextStyle,
    this.titleTextStyle,
    this.systemOverlayStyle,

    /// custom
    this.showLeading = true,
    this.onLeadingPress,
    this.titleText = "",
    this.theme,
    this.styles,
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

  /// 背景颜色
  final Color? backgroundColor;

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
  Size get preferredSize => Size.fromHeight(
        _styles.activeTheme.navBarHeight ?? 0,
      );

  /// 高
  final double? toolbarHeight;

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

  /// 自定义主题
  final DSNavBarTheme? theme;

  /// 自定义样式
  final DSNavBarStyles? styles;

  /// 当前组件样式(Null Safety)
  DSNavBarStyles get _styles =>
      styles ??
      DSNavBarStyles(
        theme: theme,
        titleTextStyle: titleTextStyle,
      );

  TextStyle get _titleTextStyle => _styles.getTitleTextStyle();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: renderLeading(context),
      automaticallyImplyLeading: automaticallyImplyLeading,
      title: renderTitle(),
      actions: actions,
      flexibleSpace: flexibleSpace,
      bottom: bottom,
      elevation: elevation,
      shadowColor: shadowColor,
      shape: shape,
      backgroundColor:
          backgroundColor ?? _styles.activeTheme.navBarBackgroundColor,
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
      toolbarHeight: toolbarHeight ?? _styles.activeTheme.navBarHeight,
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
  Widget? renderLeading(BuildContext context) {
    if (!showLeading) {
      return null;
    }
    if (leading != null) {
      return leading;
    }
    return DSTouchable(
      onPress: () => handleLeadingPress(context),
      child: DSIcon(
        DSIcons.arrowLeft,
        size: _styles.activeTheme.navBarLeadingIconSize,
        color: _styles.activeTheme.navBarLeadingIconColor,
      ),
    );
  }

  /// 标题
  Widget? renderTitle() {
    if (title != null) {
      return title;
    }
    if (titleText != null) {
      return DSText(
        data: titleText,
        style: _titleTextStyle,
      );
    }
  }
}
