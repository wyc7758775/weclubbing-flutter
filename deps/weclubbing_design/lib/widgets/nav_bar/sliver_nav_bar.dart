part of 'nav_bar.dart';

///
typedef DSSliverNavBarWidgetsBuilder = List<Widget> Function(
  BuildContext context,
  double shrinkOffset,
  double? minExtent,
  double maxExtent,
  bool overlapsContent,
);

/// 导航栏
class DSSliverNavBar extends StatelessWidget {
  /// 构造
  const DSSliverNavBar({
    Key? key,

    /// [ExtendedSliverAppbar]
    this.toolbarBuilder,
    this.background,
    this.showSafeArea = false,
    this.safeAreaHeight,
    this.toolbarHeight,
    this.onBuild,

    /// [AppBar]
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

    /// [DSNavBar]
    this.showLeading = true,
    this.onLeadingPress,
    this.titleText = "",
    this.leadingButtonThemeData,

    /// [DSSliverNavBar]
    this.toolbarInactiveBackgroundColor = Colors.transparent,
    this.toolbarActiveBackgroundColor,
    this.toolbarInactiveTextColor,
    this.toolbarActiveTextColor,
    this.toolbarInactiveIconColor,
    this.toolbarActiveIconColor,
    this.leadingBuilder,
    this.titleBuilder,
    this.actionsBuilder,
  }) : super(key: key);

  /// [ExtendedSliverAppbar]
  /// 导航栏构建器
  final ExtendedSliverWidgetBuilder? toolbarBuilder;

  /// 背景组件
  final Widget? background;

  /// 导航栏高度
  final double? toolbarHeight;

  /// 是否展开导航栏安全距离
  final bool showSafeArea;

  /// 导航栏安全距离
  final double? safeAreaHeight;

  /// 构建回调
  final ExtendedSliverAppbarBuildCallback? onBuild;

  /// [AppBar]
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

  /// [DSNavBar]
  /// 是否显示左侧组件
  final bool showLeading;

  /// 左侧点击回调
  final VoidCallback? onLeadingPress;

  /// 标题
  final String? titleText;

  /// 左侧按钮主题
  final DSButtonThemeData? leadingButtonThemeData;

  /// [DSSliverNavBar]
  /// 导航栏非活动背景颜色
  final Color toolbarInactiveBackgroundColor;

  /// 导航栏活动背景颜色
  final Color? toolbarActiveBackgroundColor;

  /// 导航栏非活动文字颜色
  final Color? toolbarInactiveTextColor;

  /// 导航栏活动文字颜色
  final Color? toolbarActiveTextColor;

  /// 导航栏非活动图标颜色
  final Color? toolbarInactiveIconColor;

  /// 导航栏活动图标颜色
  final Color? toolbarActiveIconColor;

  /// 左侧内容构建器
  final ExtendedSliverWidgetBuilder? leadingBuilder;

  /// 标题内容构建器
  final ExtendedSliverWidgetBuilder? titleBuilder;

  /// 右侧内容构建器
  final DSSliverNavBarWidgetsBuilder? actionsBuilder;

  @override
  Widget build(BuildContext context) {
    final SafeArea? safeArea =
        context.findAncestorWidgetOfExactType<SafeArea>();
    double _safeAreaHeight = safeAreaHeight ?? 0;
    if (showSafeArea &&
        safeAreaHeight == null &&
        (safeArea == null || !safeArea.top)) {
      _safeAreaHeight = MediaQuery.of(context).padding.top;
    }

    final _navBarThemeData = DSNavBarTheme.of(context);
    final _toolbarHeight = toolbarHeight ?? _navBarThemeData.navBarHeight ?? 0;

    return ExtendedSliverAppbar(
      toolbarBuilder: toolbarBuilder ??
          (context, shrinkOffset, minExtent, maxExtent, overlapsContent) {
            // 变化系数(0...1)
            final double _ratio =
                (shrinkOffset / (maxExtent - minExtent!)).clamp(0.0, 1.0);
            final _backgroundColor = Color.lerp(
                toolbarInactiveBackgroundColor,
                toolbarActiveBackgroundColor ??
                    _navBarThemeData.navBarBackgroundColor,
                _ratio);
            final _textColor = Color.lerp(
              toolbarInactiveTextColor ?? _navBarThemeData.navBarTitleTextColor,
              toolbarActiveTextColor ?? _navBarThemeData.navBarTitleTextColor,
              _ratio,
            );
            final _iconColor = Color.lerp(
              toolbarInactiveIconColor ??
                  _navBarThemeData.navBarLeadingIconColor,
              toolbarActiveIconColor ?? _navBarThemeData.navBarLeadingIconColor,
              _ratio,
            );
            final _nextNavBarThemeData = _navBarThemeData.merge(
              DSNavBarThemeData(
                navBarTitleTextColor: _textColor,
                navBarLeadingIconColor: _iconColor,
                navBarBackgroundColor: Colors.transparent,
                navBarHeight: _toolbarHeight,
              ),
            );
            final _leading = leadingBuilder != null
                ? leadingBuilder!(context, shrinkOffset, minExtent, maxExtent,
                    overlapsContent)
                : leading;
            final _title = titleBuilder != null
                ? titleBuilder!(context, shrinkOffset, minExtent, maxExtent,
                    overlapsContent)
                : title;
            final _actions = actionsBuilder != null
                ? actionsBuilder!(context, shrinkOffset, minExtent, maxExtent,
                    overlapsContent)
                : actions;
            final _iconTheme = IconTheme.of(context)
                .copyWith(color: _iconColor)
                .merge(iconTheme);
            final _actionsIconTheme = IconTheme.of(context)
                .copyWith(color: _iconColor)
                .merge(actionsIconTheme);
            final _dsTextBodyStyles =
                (DSTextTheme.of(context).body ?? const TextStyle())
                    .copyWith(color: _textColor);
            final dsTextThemeData = DSTextThemeData(body: _dsTextBodyStyles);
            return DefaultTextStyle.merge(
              style: TextStyle(color: _textColor),
              child: DSTextTheme.merge(
                data: dsTextThemeData,
                child: DSNavBarTheme.merge(
                  data: _nextNavBarThemeData,
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    padding: EdgeInsets.only(top: _safeAreaHeight),
                    color: _backgroundColor,
                    child: DSNavBar(
                      leading: _leading,
                      automaticallyImplyLeading: automaticallyImplyLeading,
                      title: _title,
                      actions: _actions,
                      flexibleSpace: flexibleSpace,
                      bottom: bottom,
                      elevation: elevation,
                      shadowColor: shadowColor,
                      shape: shape,
                      foregroundColor: foregroundColor,
                      brightness: brightness,
                      iconTheme: _iconTheme,
                      actionsIconTheme: _actionsIconTheme,
                      textTheme: textTheme,
                      primary: false,
                      centerTitle: centerTitle,
                      excludeHeaderSemantics: excludeHeaderSemantics,
                      titleSpacing: titleSpacing,
                      toolbarOpacity: toolbarOpacity,
                      bottomOpacity: bottomOpacity,
                      leadingWidth: leadingWidth,
                      backwardsCompatibility: backwardsCompatibility,
                      toolbarTextStyle: toolbarTextStyle,
                      titleTextStyle: titleTextStyle,
                      systemOverlayStyle: systemOverlayStyle,

                      /// custom
                      showLeading: showLeading,
                      onLeadingPress: onLeadingPress,
                      titleText: titleText,
                      leadingButtonThemeData: leadingButtonThemeData,
                    ),
                  ),
                ),
              ),
            );
          },
      background: background,
      toolbarHeight: _toolbarHeight + _safeAreaHeight,
      onBuild: onBuild,
    );
  }
}
