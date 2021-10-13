part of 'tabs.dart';

/// 标签栏标签
class DSTabBarTab extends StatelessWidget {
  /// 构造
  const DSTabBarTab({
    Key? key,
    this.text,
    this.icon,
    this.iconMargin = const EdgeInsets.only(bottom: 10.0),
    this.size,
    this.child,
  })  : assert(text != null || child != null || icon != null),
        assert(text == null || child == null),
        super(key: key);

  ///
  final String? text;

  ///
  final Widget? icon;

  ///
  final EdgeInsetsGeometry iconMargin;

  ///
  final double? size;

  ///
  final Widget? child;

  Widget _buildLabelText() {
    return child ??
        DSText(
          data: text,
          type: DSTextType.title3,
          softWrap: false,
          overflow: TextOverflow.fade,
        );
  }

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasMaterial(context));

    final _scope = _DSTabBarScope.of(context);
    final scrollDirection = _scope.parent.scrollDirection;

    double height;
    Widget? label;
    if (icon == null) {
      height = size ?? _kTabHeight;
      label = _buildLabelText();
    } else if (text == null && child == null) {
      height = size ?? _kTabHeight;
      label = icon;
    } else {
      height = size ?? _kTextAndIconTabHeight;
      label = Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(
            margin: iconMargin,
            child: icon,
          ),
          _buildLabelText(),
        ],
      );
    }

    return SizedBox(
      height: scrollDirection == Axis.horizontal ? height : null,
      width: scrollDirection == Axis.horizontal ? null : height,
      child: Center(
        widthFactor: 1.0,
        child: label,
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('text', text, defaultValue: null));
    properties
        .add(DiagnosticsProperty<Widget>('icon', icon, defaultValue: null));
  }
}
