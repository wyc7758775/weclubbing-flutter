part of 'touchable.dart';

/// 触摸点击主题数据
@immutable
class DSTouchableThemeData with Diagnosticable {
  /// 构造
  const DSTouchableThemeData({
    this.style,
  });

  /// 亮色
  const DSTouchableThemeData.light({
    this.style = const ButtonStyle(),
  });

  /// 暗色
  const DSTouchableThemeData.dark({
    this.style = const ButtonStyle(),
  });

  /// 样式
  final ButtonStyle? style;

  /// 拷贝
  DSTouchableThemeData copyWith({
    ButtonStyle? style,
  }) {
    return DSTouchableThemeData(
      style: style ?? this.style,
    );
  }

  /// 合并
  DSTouchableThemeData merge(DSTouchableThemeData? other) {
    return copyWith(
      style: other?.style,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSTouchableThemeData lerp(
      DSTouchableThemeData? a, DSTouchableThemeData? b, double t) {
    return DSTouchableThemeData(
      style: ButtonStyle.lerp(a?.style, b?.style, t),
    );
  }

  @override
  int get hashCode {
    return style.hashCode;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSTouchableThemeData && other.style == style;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
        DiagnosticsProperty<ButtonStyle>('style', style, defaultValue: null));
  }
}

/// 触摸点击主题
class DSTouchableTheme extends InheritedTheme {
  /// 构造
  const DSTouchableTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSTouchableThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSTouchableTheme.of(context).merge(data);
        return DSTouchableTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSTouchableThemeData data;

  /// 上下文主题数据
  static DSTouchableThemeData of(BuildContext context) {
    final DSTouchableTheme? touchableTheme =
        context.dependOnInheritedWidgetOfExactType<DSTouchableTheme>();
    return touchableTheme?.data ?? DSTheme.of(context).touchableThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSTouchableTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSTouchableTheme oldWidget) => data != oldWidget.data;
}
