part of 'dropdown_menu.dart';

/// 下拉菜单主题
@immutable
class DSDropdownMenuThemeData with Diagnosticable {
  ///
  DSDropdownMenuThemeData({
    this.backgroundColor,
    this.maskColor,
  });

  /// 亮色
  const DSDropdownMenuThemeData.light({
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.maskColor = const Color(0x80000000),
  });

  /// 暗色
  const DSDropdownMenuThemeData.dark({
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.maskColor = const Color(0x80000000),
  });

  /// 背景颜色
  final Color? backgroundColor;

  /// 选项字体颜色
  final Color? maskColor;

  /// 复制
  DSDropdownMenuThemeData copyWith({
    Color? backgroundColor,
    Color? maskColor,
  }) {
    return DSDropdownMenuThemeData(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      maskColor: maskColor ?? this.maskColor,
    );
  }

  /// 合并
  DSDropdownMenuThemeData merge(DSDropdownMenuThemeData? other) {
    return copyWith(
      backgroundColor: other?.backgroundColor,
      maskColor: other?.maskColor,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSDropdownMenuThemeData lerp(
      DSDropdownMenuThemeData? a, DSDropdownMenuThemeData? b, double t) {
    return DSDropdownMenuThemeData(
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      maskColor: Color.lerp(a?.maskColor, b?.maskColor, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      backgroundColor,
      maskColor,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSDropdownMenuThemeData &&
        other.backgroundColor == backgroundColor &&
        other.maskColor == maskColor;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('maskColor', maskColor, defaultValue: null));
  }
}

/// 导航栏主题
class DSDropdownMenuTheme extends InheritedTheme {
  /// 构造
  const DSDropdownMenuTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSDropdownMenuThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSDropdownMenuTheme.of(context).merge(data);
        return DSDropdownMenuTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSDropdownMenuThemeData data;

  /// 上下文主题数据
  static DSDropdownMenuThemeData of(BuildContext context) {
    final DSDropdownMenuTheme? dropdownMenuTheme =
        context.dependOnInheritedWidgetOfExactType<DSDropdownMenuTheme>();
    return dropdownMenuTheme?.data ?? DSTheme.of(context).dropdownMenuThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSDropdownMenuTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSDropdownMenuTheme oldWidget) =>
      data != oldWidget.data;
}
