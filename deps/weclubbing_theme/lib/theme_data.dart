part of 'weclubbing_theme.dart';

/// 自定义主题数据
@immutable
class WBThemeData with Diagnosticable {
  /// 构造
  factory WBThemeData({
    WBTypographyData? typography,
    WBColorSchemeData? colorScheme,
    WBSizeData? size,
  }) =>
      WBThemeData.light();

  /// 亮色
  factory WBThemeData.light() => WBThemeData._(
        typography: WBTypographyData.light(),
        colorScheme: WBColorSchemeData.light(),
        size: WBSizeData(),
      );

  /// 暗黑
  factory WBThemeData.dark() => WBThemeData._(
        typography: WBTypographyData.dark(),
        colorScheme: WBColorSchemeData.dark(),
        size: WBSizeData(),
      );

  /// 主题数据
  const WBThemeData._({
    required this.typography,
    required this.colorScheme,
    required this.size,
  });

  /// 文本主题
  final WBTypographyData typography;

  /// 文本主题
  final WBColorSchemeData colorScheme;

  /// 间隔主题
  final WBSizeData size;

  /// 拷贝
  WBThemeData copyWith({
    WBTypographyData? typography,
    WBColorSchemeData? colorScheme,
    WBSizeData? size,
  }) =>
      WBThemeData._(
        typography: typography ?? this.typography,
        colorScheme: colorScheme ?? this.colorScheme,
        size: size ?? this.size,
      );

  /// 线性插值
  static WBThemeData lerp(WBThemeData a, WBThemeData b, double t) =>
      WBThemeData._(
        typography: WBTypographyData.lerp(a.typography, b.typography, t),
        colorScheme: WBColorSchemeData.lerp(a.colorScheme, b.colorScheme, t),
        size: WBSizeData.lerp(a.size, b.size, t),
      );

  /// 相等判断
  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is WBThemeData &&
        other.typography == typography &&
        other.colorScheme == colorScheme &&
        other.size == size;
  }

  /// 哈希码
  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      typography,
      colorScheme,
      size,
    ];
    return hashList(values);
  }

  /// 调试填充属性
  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    final defaultTheme = WBThemeData.light();
    properties.add(EnumProperty<WBTypographyData>('typography', typography,
        defaultValue: defaultTheme.typography, level: DiagnosticLevel.debug));
    properties.add(EnumProperty<WBColorSchemeData>('colorScheme', colorScheme,
        defaultValue: defaultTheme.colorScheme, level: DiagnosticLevel.debug));
    properties.add(EnumProperty<WBSizeData>('size', size,
        defaultValue: defaultTheme.size, level: DiagnosticLevel.debug));
  }
}
