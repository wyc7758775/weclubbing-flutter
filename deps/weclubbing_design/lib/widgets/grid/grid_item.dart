part of 'grid.dart';

/// 宫格项
class DSGridItem extends StatelessWidget {
  /// 构造
  const DSGridItem({
    Key? key,
    this.text,
    this.icon,
    this.iconUrl,
    this.dot = false,
    this.badge,
    this.decoration,
    this.clipBehavior = Clip.none,
    this.textStyle,
    this.badgeThemeData,
    this.buttonThemeData,
    this.onPress,
    this.onLongPress,
    this.iconWidget,
    this.textWidget,
    this.child,
  }) : super(key: key);

  /// 内容
  final String? text;

  /// 图标
  final IconData? icon;

  /// 图标链接
  final String? iconUrl;

  /// 徽标红点
  final bool dot;

  /// 徽标内容
  final String? badge;

  ///
  final BoxDecoration? decoration;

  ///
  final Clip clipBehavior;

  /// 文字样式
  final TextStyle? textStyle;

  /// 徽标主题
  final DSBadgeThemeData? badgeThemeData;

  /// 触摸主题
  final DSButtonThemeData? buttonThemeData;

  /// 点击
  final VoidCallback? onPress;

  /// 长按
  final VoidCallback? onLongPress;

  /// 自定义图标
  final Widget? iconWidget;

  /// 自定义文字
  final Widget? textWidget;

  /// 自定义宫格的所有内容
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final gridThemeData = DSGridTheme.of(context);
    final scope = DSGridScope.of(context);
    final parent = scope.parent;
    final double _size = scope.constraints.maxWidth / parent.columnNum;
    final int _index = parent.children.indexOf(this);

    final _surround = parent.border && parent.gutter > 0.0;
    final _borderColor = gridThemeData.borderColor ?? Colors.transparent;
    final _borderWidth = gridThemeData.borderWidth ?? 0;
    final _borderSide = BorderSide(color: _borderColor, width: _borderWidth);
    final _decoration = parent.border
        ? decoration ??
            BoxDecoration(
              border: Border(
                right: _borderSide,
                bottom: _borderSide,
                left: _surround ? _borderSide : BorderSide.none,
                top: _surround ? _borderSide : BorderSide.none,
              ),
            )
        : decoration;

    final _buttonThemeData = DSButtonThemeData(
      buttonMediumSizeHeight: gridThemeData.itemHeight,
      buttonNormalTypeColor: gridThemeData.itemColor,
      buttonNormalTypeBackgroundColor: gridThemeData.itemContentBackgroundColor,
      buttonNormalTypeHighlightColor: gridThemeData.itemContentActiveColor,
    ).merge(buttonThemeData);
    final _width = _size;
    final _height =
        (parent.square ? _size : gridThemeData.itemHeight) ?? double.infinity;

    return DSButtonTheme.merge(
      data: _buttonThemeData,
      child: Container(
        width: _width,
        height: _height,
        constraints: BoxConstraints(
          minWidth: _width,
          maxWidth: _width,
          minHeight: _height,
          maxHeight: _height,
        ),
        padding: EdgeInsets.only(right: parent.gutter),
        margin: EdgeInsets.only(
          top: _index >= parent.columnNum ? parent.gutter : 0,
        ),
        child: Container(
          decoration: _decoration,
          clipBehavior: clipBehavior,
          child: DSButton(
            round: false,
            padding: gridThemeData.itemContentPadding,
            mainAxisSize: MainAxisSize.max,
            onPress: onPress,
            onLongPress: onLongPress,
            child: child != null
                ? child!
                : Flex(
                    mainAxisAlignment: parent.center
                        ? MainAxisAlignment.center
                        : MainAxisAlignment.start,
                    crossAxisAlignment: parent.center
                        ? CrossAxisAlignment.center
                        : CrossAxisAlignment.start,
                    direction: parent.contentDirection,
                    children: _buildContent(context),
                  ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildContent(BuildContext context) {
    final gridThemeData = DSGridTheme.of(context);
    return <Widget>[
      _buildIcon(context),
      SizedBox(
        width: gridThemeData.itemContentSpacer,
        height: gridThemeData.itemContentSpacer,
      ),
      _buildText(context),
    ];
  }

  Widget _buildIcon(BuildContext context) {
    final DSGrid parent = DSGridScope.of(context).parent;
    if (iconWidget != null) {
      return iconWidget!;
    }

    final gridThemeData = DSGridTheme.of(context);
    Widget? _icon;
    if (icon != null || iconUrl != null) {
      _icon = DSIcon(
        icon: icon,
        iconUrl: iconUrl,
        size: parent.iconSize ?? gridThemeData.itemIconSize,
        color: gridThemeData.itemColor,
        dot: dot,
        badge: badge,
        badgeThemeData: badgeThemeData,
      );
    }
    if (dot || badge != null) {
      _icon = DSBadge(dot: dot, content: badge ?? '', child: _icon);
    }
    return _icon ?? const SizedBox.shrink();
  }

  Widget _buildText(BuildContext context) {
    if (textWidget != null) {
      return textWidget!;
    }
    if (text != null) {
      final themeData = DSTheme.of(context);
      final gridThemeData = DSGridTheme.of(context);
      final _textStyle = (themeData.textThemeData.body ?? const TextStyle())
          .copyWith(
            fontSize: gridThemeData.itemFontSize,
            color: gridThemeData.itemColor,
          )
          .merge(textStyle);
      return DSText(data: text, style: _textStyle);
    }
    return const SizedBox.shrink();
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties.add(DiagnosticsProperty<String>('text', text));
    properties.add(DiagnosticsProperty<IconData>('icon', icon));
    properties.add(DiagnosticsProperty<String>('iconUrl', iconUrl));
    properties.add(DiagnosticsProperty<bool>('dot', dot, defaultValue: false));
    properties.add(DiagnosticsProperty<String>('badge', badge));
    properties.add(DiagnosticsProperty<TextStyle>('textStyle', textStyle));
    properties.add(DiagnosticsProperty<DSBadgeThemeData>(
        'badgeThemeData', badgeThemeData));
    properties.add(DiagnosticsProperty<DSButtonThemeData>(
        'buttonThemeData', buttonThemeData));
    properties.add(DiagnosticsProperty<VoidCallback>('onPress', onPress));
    properties
        .add(DiagnosticsProperty<VoidCallback>('onLongPress', onLongPress));
    properties.add(DiagnosticsProperty<Widget>('iconWidget', iconWidget));
    properties.add(DiagnosticsProperty<Widget>('textWidget', textWidget));
    properties.add(DiagnosticsProperty<Widget>('child', child));
    super.debugFillProperties(properties);
  }
}
