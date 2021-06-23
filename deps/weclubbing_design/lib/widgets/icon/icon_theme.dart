part of 'icon.dart';

/// 图标主题数据
@immutable
class DSIconThemeData with Diagnosticable {
  /// 构造
  const DSIconThemeData({
    this.iconSize12,
    this.iconSize16,
    this.iconSize20,
    this.iconSize24,
    this.iconSize32,
    this.iconSize40,
    this.iconSize44,
  });

  /// 亮色
  const DSIconThemeData.light({
    this.iconSize12 = 12,
    this.iconSize16 = 16,
    this.iconSize20 = 20,
    this.iconSize24 = 24,
    this.iconSize32 = 32,
    this.iconSize40 = 40,
    this.iconSize44 = 44,
  });

  /// 暗色
  const DSIconThemeData.dark({
    this.iconSize12 = 12,
    this.iconSize16 = 16,
    this.iconSize20 = 20,
    this.iconSize24 = 24,
    this.iconSize32 = 32,
    this.iconSize40 = 40,
    this.iconSize44 = 44,
  });

  /// 12
  final double? iconSize12;

  /// 16
  final double? iconSize16;

  /// 20
  final double? iconSize20;

  /// 24
  final double? iconSize24;

  /// 32
  final double? iconSize32;

  /// 40
  final double? iconSize40;

  /// 44
  final double? iconSize44;

  /// 拷贝
  DSIconThemeData copyWith({
    double? iconSize12,
    double? iconSize16,
    double? iconSize20,
    double? iconSize24,
    double? iconSize32,
    double? iconSize40,
    double? iconSize44,
  }) {
    return DSIconThemeData(
      iconSize12: iconSize12 ?? this.iconSize12,
      iconSize16: iconSize16 ?? this.iconSize16,
      iconSize20: iconSize20 ?? this.iconSize20,
      iconSize24: iconSize24 ?? this.iconSize24,
      iconSize32: iconSize32 ?? this.iconSize32,
      iconSize40: iconSize40 ?? this.iconSize40,
      iconSize44: iconSize44 ?? this.iconSize44,
    );
  }

  /// 合并
  DSIconThemeData merge(DSIconThemeData? other) {
    return copyWith(
      iconSize12: other?.iconSize12,
      iconSize16: other?.iconSize16,
      iconSize20: other?.iconSize20,
      iconSize24: other?.iconSize24,
      iconSize32: other?.iconSize32,
      iconSize40: other?.iconSize40,
      iconSize44: other?.iconSize44,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSIconThemeData lerp(
      DSIconThemeData? a, DSIconThemeData? b, double t) {
    return DSIconThemeData(
      iconSize12: lerpDouble(a?.iconSize12, b?.iconSize12, t),
      iconSize16: lerpDouble(a?.iconSize16, b?.iconSize16, t),
      iconSize20: lerpDouble(a?.iconSize20, b?.iconSize20, t),
      iconSize24: lerpDouble(a?.iconSize24, b?.iconSize24, t),
      iconSize32: lerpDouble(a?.iconSize32, b?.iconSize32, t),
      iconSize40: lerpDouble(a?.iconSize40, b?.iconSize40, t),
      iconSize44: lerpDouble(a?.iconSize44, b?.iconSize44, t),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is DSIconThemeData &&
        other.iconSize12 == iconSize12 &&
        other.iconSize16 == iconSize16 &&
        other.iconSize20 == iconSize20 &&
        other.iconSize24 == iconSize24 &&
        other.iconSize32 == iconSize32 &&
        other.iconSize40 == iconSize40 &&
        other.iconSize44 == iconSize44;
  }

  @override
  int get hashCode {
    return hashValues(
      iconSize12,
      iconSize16,
      iconSize20,
      iconSize24,
      iconSize32,
      iconSize40,
      iconSize44,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    const DSIconThemeData defaultTheme = DSIconThemeData.light();
    properties.add(DiagnosticsProperty<double>('iconSize12', iconSize12,
        defaultValue: defaultTheme.iconSize12));
    properties.add(DiagnosticsProperty<double>('iconSize16', iconSize16,
        defaultValue: defaultTheme.iconSize16));
    properties.add(DiagnosticsProperty<double>('iconSize20', iconSize20,
        defaultValue: defaultTheme.iconSize20));
    properties.add(DiagnosticsProperty<double>('iconSize24', iconSize24,
        defaultValue: defaultTheme.iconSize24));
    properties.add(DiagnosticsProperty<double>('iconSize32', iconSize32,
        defaultValue: defaultTheme.iconSize32));
    properties.add(DiagnosticsProperty<double>('iconSize40', iconSize40,
        defaultValue: defaultTheme.iconSize40));
    properties.add(DiagnosticsProperty<double>('iconSize44', iconSize44,
        defaultValue: defaultTheme.iconSize44));
  }
}

/// 文本主题
class DSIconTheme extends InheritedTheme {
  /// 构造
  const DSIconTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSIconThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSIconTheme.of(context).merge(data);
        return DSIconTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题
  final DSIconThemeData data;

  /// 上下文搜索
  static DSIconThemeData of(BuildContext context) {
    final DSIconTheme? iconTheme =
        context.dependOnInheritedWidgetOfExactType<DSIconTheme>();
    return iconTheme?.data ?? DSTheme.of(context).iconThemeData;
  }

  @override
  bool updateShouldNotify(DSIconTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSIconTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
