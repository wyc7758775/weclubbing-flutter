part of 'weclubbing_theme.dart';

/// 间距
@immutable
class WBSizeData with Diagnosticable {
  /// 构造
  factory WBSizeData({
    double? s2,
    double? s4,
    double? s6,
    double? s8,
    double? s10,
    double? s12,
    double? s14,
    double? s15,
    double? s16,
    double? s18,
    double? s20,
    double? s24,
    double? radius4,
    double? radius8,
    double? radius12,
    double? iconSize12,
    double? iconSize16,
    double? iconSize20,
    double? iconSize24,
    double? iconSize32,
    double? iconSize40,
    double? iconSize44,
    double? iconSize48,
  }) =>
      WBSizeData._(
        s2: s2 ?? 2,
        s4: s4 ?? 4,
        s6: s6 ?? 6,
        s8: s8 ?? 8,
        s10: s10 ?? 10,
        s12: s12 ?? 12,
        s14: s14 ?? 14,
        s15: s15 ?? 15,
        s16: s16 ?? 16,
        s18: s18 ?? 18,
        s20: s20 ?? 20,
        s24: s24 ?? 24,
        radius4: radius4 ?? 4,
        radius8: radius8 ?? 8,
        radius12: radius12 ?? 12,
        iconSize12: iconSize12 ?? 12,
        iconSize16: iconSize16 ?? 16,
        iconSize20: iconSize20 ?? 20,
        iconSize24: iconSize24 ?? 24,
        iconSize32: iconSize32 ?? 32,
        iconSize40: iconSize40 ?? 40,
        iconSize44: iconSize44 ?? 44,
        iconSize48: iconSize48 ?? 48,
      );

  /// 构造
  const WBSizeData._({
    this.s2 = 2,
    this.s4 = 4,
    this.s6 = 6,
    this.s8 = 8,
    this.s10 = 10,
    this.s12 = 12,
    this.s14 = 14,
    this.s15 = 15,
    this.s16 = 16,
    this.s18 = 18,
    this.s20 = 20,
    this.s24 = 24,
    this.radius4 = 4,
    this.radius8 = 8,
    this.radius12 = 12,
    this.iconSize12 = 12,
    this.iconSize16 = 16,
    this.iconSize20 = 20,
    this.iconSize24 = 24,
    this.iconSize32 = 32,
    this.iconSize40 = 40,
    this.iconSize44 = 44,
    this.iconSize48 = 48,
  });

  ///  间距 s2
  final double s2;

  /// 间距 s4
  final double s4;

  /// 间距 14
  final double s14;

  /// 间距 12
  final double s12;

  /// 间距 10
  final double s10;

  /// 间距 s8
  final double s8;

  /// 间距 s6
  final double s6;

  /// 间距 15
  final double s15;

  /// 间距 16
  final double s16;

  /// 间距 18
  final double s18;

  /// 间距 20
  final double s20;

  /// 间距 24
  final double s24;

  /// SmallRadius 小卡片圆角 4
  final double radius4;

  /// MediumRadius 中卡片圆角 8
  final double radius8;

  /// LargeRadius 大卡片圆角 12
  final double radius12;

  /// 图标大小 12
  final double iconSize12;

  /// 图标大小 16
  final double iconSize16;

  /// 图标大小 20
  final double iconSize20;

  /// 图标大小 24
  final double iconSize24;

  /// 图标大小 32
  final double iconSize32;

  /// 图标大小 40
  final double iconSize40;

  /// 图标大小 44
  final double iconSize44;

  /// 图标大小 48
  final double iconSize48;

  /// 拷贝
  WBSizeData copyWith({
    double? s2,
    double? s4,
    double? s6,
    double? s8,
    double? s10,
    double? s12,
    double? s14,
    double? s15,
    double? s16,
    double? s18,
    double? s20,
    double? s24,
    double? radius4,
    double? radius8,
    double? radius12,
    double? iconSize12,
    double? iconSize16,
    double? iconSize20,
    double? iconSize24,
    double? iconSize32,
    double? iconSize40,
    double? iconSize44,
    double? iconSize48,
  }) {
    return WBSizeData(
      s2: s2 ?? this.s2,
      s4: s4 ?? this.s4,
      s6: s6 ?? this.s6,
      s8: s8 ?? this.s8,
      s10: s10 ?? this.s10,
      s12: s12 ?? this.s12,
      s14: s14 ?? this.s14,
      s15: s15 ?? this.s15,
      s16: s16 ?? this.s16,
      s18: s18 ?? this.s18,
      s20: s20 ?? this.s20,
      s24: s24 ?? this.s24,
      radius4: radius4 ?? this.radius4,
      radius8: radius8 ?? this.radius8,
      radius12: radius12 ?? this.radius12,
      iconSize12: iconSize12 ?? this.iconSize12,
      iconSize16: iconSize16 ?? this.iconSize16,
      iconSize20: iconSize20 ?? this.iconSize20,
      iconSize24: iconSize24 ?? this.iconSize24,
      iconSize32: iconSize32 ?? this.iconSize32,
      iconSize40: iconSize40 ?? this.iconSize40,
      iconSize44: iconSize44 ?? this.iconSize44,
      iconSize48: iconSize48 ?? this.iconSize48,
    );
  }

  /// 合并
  WBSizeData merge(WBSizeData? other) {
    return copyWith(
      s2: other?.s2,
      s4: other?.s4,
      s6: other?.s6,
      s8: other?.s8,
      s10: other?.s10,
      s12: other?.s12,
      s14: other?.s14,
      s15: other?.s15,
      s16: other?.s16,
      s18: other?.s18,
      s20: other?.s20,
      s24: other?.s24,
      radius4: other?.radius4,
      radius8: other?.radius8,
      radius12: other?.radius12,
      iconSize12: other?.iconSize12,
      iconSize16: other?.iconSize16,
      iconSize20: other?.iconSize20,
      iconSize24: other?.iconSize24,
      iconSize32: other?.iconSize32,
      iconSize40: other?.iconSize40,
      iconSize44: other?.iconSize44,
      iconSize48: other?.iconSize48,
    );
  }

  /// 线性插值
  static WBSizeData lerp(WBSizeData a, WBSizeData b, double t) {
    return WBSizeData(
      s2: ui.lerpDouble(a.s2, b.s2, t)!,
      s4: ui.lerpDouble(a.s4, b.s4, t)!,
      s6: ui.lerpDouble(a.s6, b.s6, t)!,
      s8: ui.lerpDouble(a.s8, b.s8, t)!,
      s10: ui.lerpDouble(a.s10, b.s10, t)!,
      s12: ui.lerpDouble(a.s12, b.s12, t)!,
      s14: ui.lerpDouble(a.s14, b.s14, t)!,
      s15: ui.lerpDouble(a.s15, b.s15, t)!,
      s16: ui.lerpDouble(a.s16, b.s16, t)!,
      s18: ui.lerpDouble(a.s18, b.s18, t)!,
      s20: ui.lerpDouble(a.s20, b.s20, t)!,
      s24: ui.lerpDouble(a.s24, b.s24, t)!,
      radius4: ui.lerpDouble(a.radius4, b.radius4, t)!,
      radius8: ui.lerpDouble(a.radius8, b.radius8, t)!,
      radius12: ui.lerpDouble(a.radius12, b.radius12, t)!,
      iconSize12: ui.lerpDouble(a.iconSize12, b.iconSize12, t)!,
      iconSize16: ui.lerpDouble(a.iconSize16, b.iconSize16, t)!,
      iconSize20: ui.lerpDouble(a.iconSize20, b.iconSize20, t)!,
      iconSize24: ui.lerpDouble(a.iconSize24, b.iconSize24, t)!,
      iconSize32: ui.lerpDouble(a.iconSize32, b.iconSize32, t)!,
      iconSize40: ui.lerpDouble(a.iconSize40, b.iconSize40, t)!,
      iconSize44: ui.lerpDouble(a.iconSize44, b.iconSize44, t)!,
      iconSize48: ui.lerpDouble(a.iconSize48, b.iconSize48, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is WBSizeData &&
        other.s2 == s2 &&
        other.s4 == s4 &&
        other.s6 == s6 &&
        other.s8 == s8 &&
        other.s10 == s10 &&
        other.s12 == s12 &&
        other.s14 == s14 &&
        other.s15 == s15 &&
        other.s16 == s16 &&
        other.s18 == s18 &&
        other.s20 == s20 &&
        other.s24 == s24 &&
        other.radius4 == radius4 &&
        other.radius8 == radius8 &&
        other.radius12 == radius12 &&
        other.iconSize12 == iconSize12 &&
        other.iconSize16 == iconSize16 &&
        other.iconSize20 == iconSize20 &&
        other.iconSize24 == iconSize24 &&
        other.iconSize32 == iconSize32 &&
        other.iconSize40 == iconSize40 &&
        other.iconSize44 == iconSize44 &&
        other.iconSize48 == iconSize48;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      s2,
      s4,
      s6,
      s8,
      s10,
      s12,
      s14,
      s15,
      s16,
      s18,
      s20,
      s24,
      radius4,
      radius8,
      radius12,
      iconSize12,
      iconSize16,
      iconSize20,
      iconSize24,
      iconSize32,
      iconSize40,
      iconSize44,
      iconSize48,
    ];
    return hashList(values);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    final defaultTheme = WBSizeData();
    properties.add(DoubleProperty('s2', s2, defaultValue: defaultTheme.s2));
    properties.add(DoubleProperty('s2', s2, defaultValue: defaultTheme.s2));
    properties.add(DoubleProperty('s4', s4, defaultValue: defaultTheme.s4));
    properties.add(DoubleProperty('s6', s6, defaultValue: defaultTheme.s6));
    properties.add(DoubleProperty('s8', s8, defaultValue: defaultTheme.s8));
    properties.add(DoubleProperty('s10', s10, defaultValue: defaultTheme.s10));
    properties.add(DoubleProperty('s12', s12, defaultValue: defaultTheme.s12));
    properties.add(DoubleProperty('s14', s14, defaultValue: defaultTheme.s14));
    properties.add(DoubleProperty('s15', s15, defaultValue: defaultTheme.s15));
    properties.add(DoubleProperty('s16', s16, defaultValue: defaultTheme.s16));
    properties.add(DoubleProperty('s18', s18, defaultValue: defaultTheme.s18));
    properties.add(DoubleProperty('s20', s20, defaultValue: defaultTheme.s20));
    properties.add(DoubleProperty('s24', s24, defaultValue: defaultTheme.s24));
    properties.add(
        DoubleProperty('radius4', radius4, defaultValue: defaultTheme.radius4));
    properties.add(
        DoubleProperty('radius8', radius8, defaultValue: defaultTheme.radius8));
    properties.add(DoubleProperty('radius12', radius12,
        defaultValue: defaultTheme.radius12));
    properties.add(DoubleProperty('iconSize12', iconSize12,
        defaultValue: defaultTheme.iconSize12));
    properties.add(DoubleProperty('iconSize16', iconSize16,
        defaultValue: defaultTheme.iconSize16));
    properties.add(DoubleProperty('iconSize20', iconSize20,
        defaultValue: defaultTheme.iconSize20));
    properties.add(DoubleProperty('iconSize24', iconSize24,
        defaultValue: defaultTheme.iconSize24));
    properties.add(DoubleProperty('iconSize32', iconSize32,
        defaultValue: defaultTheme.iconSize32));
    properties.add(DoubleProperty('iconSize40', iconSize40,
        defaultValue: defaultTheme.iconSize40));
    properties.add(DoubleProperty('iconSize44', iconSize44,
        defaultValue: defaultTheme.iconSize44));
    properties.add(DoubleProperty('iconSize48', iconSize48,
        defaultValue: defaultTheme.iconSize48));
  }
}

/// 间距主题
class WBSizeTheme extends InheritedTheme {
  /// 构造
  const WBSizeTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    WBSizeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = WBSizeTheme.of(context).merge(data);
        return WBSizeTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题
  final WBSizeData data;

  /// 上下文搜索
  static WBSizeData of(BuildContext context) {
    final WBSizeTheme? _data =
        context.dependOnInheritedWidgetOfExactType<WBSizeTheme>();
    return _data?.data ?? WBTheme.of(context).size;
  }

  @override
  bool updateShouldNotify(WBSizeTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return WBSizeTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
