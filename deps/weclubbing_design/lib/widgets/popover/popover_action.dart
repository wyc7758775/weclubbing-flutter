part of 'popover.dart';

/// 气泡弹出框选项集合
class DSPopoverActions extends StatelessWidget {
  /// 构造
  const DSPopoverActions({
    Key? key,
    this.children = const [],
  }) : super(key: key);

  /// 子元素集合
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final _popoverThemeData = DSPopoverTheme.of(context);
    return ListView.builder(
      physics: const ClampingScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: children.length * 2 - 1,
      shrinkWrap: true,
      itemBuilder: (context, int i) {
        // 在每一列之前，添加一个1像素高的分隔线widget
        if (i.isOdd) {
          return Container(
            margin: EdgeInsets.only(
              left: _popoverThemeData.actionPadding!.left,
              right: _popoverThemeData.actionPadding!.right,
            ),
            height: _popoverThemeData.borderWidth,
            color: _popoverThemeData.borderColor,
          );
        }
        final int index = i ~/ 2;
        return children[index];
      },
    );
  }
}

/// 气泡弹出框选项
class DSPopoverAction extends StatelessWidget {
  /// 构造
  const DSPopoverAction({
    Key? key,
    this.icon,
    this.text,
    this.onPress,
    this.onLongPress,
    this.textStyle,
    this.buttonThemeData,
    this.child,
  }) : super(key: key);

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
    final _popoverThemeData = DSPopoverTheme.of(context);
    final _buttonThemeData = DSButtonThemeData(
      normalTypeTextColor: _popoverThemeData.actionTextStyle?.color,
      normalTypeBackgroundColor: _popoverThemeData.backgroundColor,
      mediumSizeHeight: _popoverThemeData.actionHeight,
      normalTypeHighlightColor: _popoverThemeData.actionActiveColor,
    ).merge(buttonThemeData);
    final _textStyle =
        textStyle ?? _popoverThemeData.actionTextStyle?.adaptTextStyle;
    final hasIcon = icon != null;
    return DSButtonTheme.merge(
      data: _buttonThemeData,
      child: DSButton(
        mainAxisAlignment:
            hasIcon ? MainAxisAlignment.start : MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        round: false,
        padding: _popoverThemeData.actionPadding,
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
              padding: _popoverThemeData.actionMargin!,
              child: Icon(
                icon,
                size: _popoverThemeData.actionIconSize,
                color: _popoverThemeData.actionIconColor,
              ),
            ),
          if (text != null && text!.isNotEmpty) Text(text!, style: _textStyle),
        ],
      ),
    );
  }
}
