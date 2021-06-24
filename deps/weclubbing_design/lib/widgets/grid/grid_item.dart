part of 'grid.dart';

/// 宫格项
class DSGridItem extends StatelessWidget {
  /// 构造
  const DSGridItem({
    Key? key,
    this.text,
    this.iconName,
    this.iconUrl,
    this.dot = false,
    this.badge = '',
    this.onClick,
    this.child,
    this.iconSlot,
    this.textSlot,
  }) : super(key: key);

  /// 列元素偏移距离
  final String? text;

  /// 列元素宽度
  final IconData? iconName;

  final String? iconUrl;

  final bool dot;

  final String badge;

  /// 	点击格子时触发
  final VoidCallback? onClick;

  /// 自定义宫格的所有内容
  final Widget? child;

  /// 自定义图标
  final Widget? iconSlot;

  /// 自定义文字
  final Widget? textSlot;

  @override
  Widget build(BuildContext context) {
    final DSGrid? parent = DSGridScope.of(context)?.parent;
    if (parent == null) {
      throw 'GridItem must be a child widget of Grid';
    }

    final int index = parent.children.indexOf(this);

    // final bool surround = parent.border && parent.gutter > 0.0;
    // final Border? border = parent.border
    //     ? Border(
    //         right: const DSHairLine(),
    //         bottom: const DSHairLine(),
    //         left: surround ? const DSHairLine() : BorderSide.none,
    //         top: surround ? const DSHairLine() : BorderSide.none,
    //       )
    //     : null;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double size = 1 / parent.columnNum * constraints.maxWidth;
        return Container(
          width: size,
          height: parent.square ? size : null,
          padding: EdgeInsets.only(right: parent.gutter),
          margin: EdgeInsets.only(
            top: index >= parent.columnNum ? parent.gutter : 0,
          ),
          child: Container(
            // padding: ThemeVars.gridItemContentPadding,
            // decoration: BoxDecoration(border: border),
            child: Flex(
              mainAxisAlignment: parent.center
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.start,
              crossAxisAlignment: parent.center
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              direction: parent.direction,
              children: _buildContext(context),
            ),
          ),
        );
      },
    );
  }

  Widget _buildIcon(BuildContext context) {
    final DSGrid? parent = DSGridScope.of(context)?.parent;

    // if (iconSlot != null) {
    //   return DSBadge(dot: dot, content: badge, child: iconSlot);
    // }
    //
    // if (iconName != null || iconUrl != null) {
    //   return DSIcon(
    //     dot: dot,
    //     iconName: iconName,
    //     iconUrl: iconUrl,
    //     size: parent!.iconSize ?? ThemeVars.gridItemIconSize,
    //     badge: badge,
    //   );
    // }
    return const SizedBox.shrink();
  }

  Widget _buildText(BuildContext context) {
    if (textSlot != null) {
      return textSlot!;
    }

    if (text != null) {
      return Text(text!);
    }

    return const SizedBox.shrink();
  }

  List<Widget> _buildContext(BuildContext context) {
    if (child != null) {
      return <Widget>[child!];
    }

    return <Widget>[
      _buildIcon(context),
      // const SizedBox(width: ThemeVars.paddingXs, height: ThemeVars.paddingXs),
      DefaultTextStyle(
        style: const TextStyle(
          // color: ThemeVars.gridItemTextColor,
          // fontSize: ThemeVars.gridItemTextFontSize,
          height: 1.5,
        ),
        child: _buildText(context),
      ),
    ];
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties.add(DiagnosticsProperty<String>('text', text));
    properties.add(DiagnosticsProperty<IconData>('iconName', iconName));
    properties.add(DiagnosticsProperty<String>('iconUrl', iconUrl));
    properties.add(DiagnosticsProperty<bool>('dot', dot, defaultValue: false));
    properties.add(DiagnosticsProperty<String>('badge', badge));
    super.debugFillProperties(properties);
  }
}
