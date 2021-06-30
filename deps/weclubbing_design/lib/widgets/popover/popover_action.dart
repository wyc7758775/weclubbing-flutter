part of 'popover.dart';

/// 气泡弹出框选项集合
class DSPopoverActions extends StatelessWidget {
  /// 构造
  const DSPopoverActions({this.children = const []});

  /// 子元素集合
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final _popoverThemeData = DSPopoverTheme.of(context);
    return DSDividerTheme.merge(
      data: DSDividerThemeData(
        padding: EdgeInsets.only(
          left: _popoverThemeData.popoverActionPadding?.left ?? 0,
          right: _popoverThemeData.popoverActionPadding?.right ?? 0,
        ),
        borderWidth: _popoverThemeData.popoverBorderWidth,
        borderColor: _popoverThemeData.popoverBorderColor,
      ),
      child: ListView.builder(
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: children.length * 2 - 1,
        shrinkWrap: true,
        itemBuilder: (context, int i) {
          // 在每一列之前，添加一个1像素高的分隔线widget
          if (i.isOdd) {
            return const DSDivider();
          }
          final int index = i ~/ 2;
          return children[index];
        },
      ),
    );
  }
}

/// 气泡弹出框选项
class DSPopoverAction extends StatelessWidget {
  /// 构造
  const DSPopoverAction({
    this.icon,
    this.text,
    this.onPress,
    this.onLongPress,
    this.textStyle,
    this.buttonThemeData,
    this.child,
  });

  /// 图标
  final IconData? icon;

  /// 文本
  final String? text;

  /// 点击
  final VoidCallback? onPress;

  /// 长按
  final VoidCallback? onLongPress;

  /// 文本样式
  final TextStyle? textStyle;

  /// 按钮主题
  final DSButtonThemeData? buttonThemeData;

  /// 子元素
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final _scope = DSPopoverScope.of(context);
    final _themeData = DSTheme.of(context);
    final _popoverThemeData = DSPopoverTheme.of(context);
    final _buttonThemeData = DSButtonThemeData(
      buttonNormalTypeColor: _popoverThemeData.popoverActionTextColor,
      buttonNormalTypeBackgroundColor: _popoverThemeData.popoverBackgroundColor,
      buttonMediumSizeHeight: _popoverThemeData.popoverActionHeight,
      buttonNormalTypeHighlightColor:
          _popoverThemeData.popoverActionActiveColor,
    ).merge(buttonThemeData);
    final _textStyle = (_themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
          fontSize: _popoverThemeData.popoverActionFontSize,
          color: _popoverThemeData.popoverActionTextColor,
        )
        .merge(textStyle);
    final hasIcon = icon != null;
    return DSButtonTheme.merge(
      data: _buttonThemeData,
      child: DSButton(
        mainAxisAlignment:
            hasIcon ? MainAxisAlignment.start : MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        round: false,
        padding: _popoverThemeData.popoverActionPadding,
        onPress: () async {
          await _scope.cancel();
          if (onPress != null) {
            onPress!();
          }
        },
        onLongPress: () async {
          await _scope.cancel();
          if (onLongPress != null) {
            onLongPress!();
          }
        },
        children: [
          if (hasIcon)
            Padding(
              padding: _popoverThemeData.popoverActionMargin ?? EdgeInsets.zero,
              child: DSIcon(
                icon: icon,
                size: _popoverThemeData.popoverActionIconSize,
                color: _popoverThemeData.popoverActionIconColor,
              ),
            ),
          DSText(data: text, style: _textStyle),
        ],
      ),
    );
  }
}
