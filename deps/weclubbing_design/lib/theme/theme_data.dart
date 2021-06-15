part of 'theme_2.dart';

/// 自定义主题数据
@immutable
class DSThemeData with Diagnosticable {
  /// 构造
  factory DSThemeData({
    ThemeData? systemThemeData,
    DSColorSchemeData? colorSchemeData,
    DSTextThemeData? textThemeData,
    DSTouchableThemeData? touchableThemeData,
    DSButtonThemeData? buttonThemeData,
    DSLoadingThemeData? loadingThemeData,
    DSNavBarThemeData? navBarData,
  }) {
    return DSThemeData.raw(
      systemThemeData: systemThemeData ?? DSThemeData.light().systemThemeData,
      colorSchemeData: colorSchemeData ?? DSThemeData.light().colorSchemeData,
      textThemeData: textThemeData ?? DSThemeData.light().textThemeData,
      touchableThemeData:
          touchableThemeData ?? DSThemeData.light().touchableThemeData,
      buttonThemeData: buttonThemeData ?? DSThemeData.light().buttonThemeData,
      loadingThemeData:
          loadingThemeData ?? DSThemeData.light().loadingThemeData,
      navBarThemeData: navBarData ?? DSThemeData.light().navBarThemeData,
    );
  }

  ///
  const DSThemeData.raw({
    required this.systemThemeData,
    required this.colorSchemeData,
    required this.textThemeData,
    required this.touchableThemeData,
    required this.buttonThemeData,
    required this.loadingThemeData,
    required this.navBarThemeData,
  });

  /// 系统主题
  final ThemeData systemThemeData;

  /// 色系
  final DSColorSchemeData colorSchemeData;

  /// 文本主题
  final DSTextThemeData textThemeData;

  /// 触摸点击主题
  final DSTouchableThemeData touchableThemeData;

  /// 按钮主题
  final DSButtonThemeData buttonThemeData;

  /// 加载主题
  final DSLoadingThemeData loadingThemeData;

  /// 导航栏主题
  final DSNavBarThemeData navBarThemeData;

  /// 亮色
  factory DSThemeData.light() => DSThemeData(
        systemThemeData: ThemeData.light(),
        colorSchemeData: const DSColorSchemeData.light(),
        textThemeData: const DSTextThemeData.light(),
        touchableThemeData: const DSTouchableThemeData.light(),
        buttonThemeData: const DSButtonThemeData.light(),
        loadingThemeData: const DSLoadingThemeData.light(),
        navBarData: const DSNavBarThemeData.light(),
      );

  /// 暗黑
  factory DSThemeData.dark() => DSThemeData(
        systemThemeData: ThemeData.dark(),
        colorSchemeData: const DSColorSchemeData.dark(),
        textThemeData: const DSTextThemeData.dark(),
        touchableThemeData: const DSTouchableThemeData.dark(),
        buttonThemeData: const DSButtonThemeData.dark(),
        loadingThemeData: const DSLoadingThemeData.dark(),
        navBarData: const DSNavBarThemeData.light(),
      );

  /// 回退
  factory DSThemeData.fallback() => DSThemeData.light();

  /// 拷贝
  DSThemeData copyWith({
    Brightness? brightness,
    ThemeData? systemThemeData,
    DSColorSchemeData? colorSchemeData,
    DSTextThemeData? textThemeData,
    DSTouchableThemeData? touchableThemeData,
    DSButtonThemeData? buttonThemeData,
    DSLoadingThemeData? loadingThemeData,
    DSNavBarThemeData? navBarData,
  }) {
    return DSThemeData.raw(
      systemThemeData: systemThemeData ?? this.systemThemeData,
      colorSchemeData: colorSchemeData ?? this.colorSchemeData,
      textThemeData: textThemeData ?? this.textThemeData,
      touchableThemeData: touchableThemeData ?? this.touchableThemeData,
      buttonThemeData: buttonThemeData ?? this.buttonThemeData,
      loadingThemeData: loadingThemeData ?? this.loadingThemeData,
      navBarThemeData: navBarData ?? this.navBarThemeData,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSThemeData lerp(DSThemeData a, DSThemeData b, double t) {
    return DSThemeData.raw(
      systemThemeData: ThemeData.lerp(a.systemThemeData, b.systemThemeData, t),
      colorSchemeData:
          DSColorSchemeData.lerp(a.colorSchemeData, b.colorSchemeData, t),
      textThemeData: DSTextThemeData.lerp(a.textThemeData, b.textThemeData, t),
      touchableThemeData: DSTouchableThemeData.lerp(
          a.touchableThemeData, b.touchableThemeData, t),
      buttonThemeData:
          DSButtonThemeData.lerp(a.buttonThemeData, b.buttonThemeData, t),
      loadingThemeData:
          DSLoadingThemeData.lerp(a.loadingThemeData, b.loadingThemeData, t),
      navBarThemeData:
          DSNavBarThemeData.lerp(a.navBarThemeData, b.navBarThemeData, t),
    );
  }

  /// 相等判断
  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is DSThemeData &&
        other.systemThemeData == systemThemeData &&
        other.colorSchemeData == colorSchemeData &&
        other.textThemeData == textThemeData &&
        other.touchableThemeData == touchableThemeData &&
        other.buttonThemeData == buttonThemeData &&
        other.loadingThemeData == loadingThemeData &&
        other.navBarThemeData == navBarThemeData;
  }

  /// 哈希码
  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      systemThemeData,
      colorSchemeData,
      textThemeData,
      touchableThemeData,
      buttonThemeData,
      loadingThemeData,
      navBarThemeData,
    ];
    return hashList(values);
  }

  /// 调试填充属性
  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    final DSThemeData defaultData = DSThemeData.fallback();
    properties.add(EnumProperty<ThemeData>('systemThemeData', systemThemeData,
        defaultValue: defaultData.systemThemeData,
        level: DiagnosticLevel.debug));
    properties.add(EnumProperty<DSColorSchemeData>(
        'colorSchemeData', colorSchemeData,
        defaultValue: defaultData.colorSchemeData,
        level: DiagnosticLevel.debug));
    properties.add(EnumProperty<DSTextThemeData>('textThemeData', textThemeData,
        defaultValue: defaultData.textThemeData, level: DiagnosticLevel.debug));
    properties.add(EnumProperty<DSTouchableThemeData>(
        'touchableThemeData', touchableThemeData,
        defaultValue: defaultData.touchableThemeData,
        level: DiagnosticLevel.debug));
    properties.add(EnumProperty<DSButtonThemeData>(
        'buttonThemeData', buttonThemeData,
        defaultValue: defaultData.buttonThemeData,
        level: DiagnosticLevel.debug));
    properties.add(EnumProperty<DSLoadingThemeData>(
        'loadingThemeData', loadingThemeData,
        defaultValue: defaultData.loadingThemeData,
        level: DiagnosticLevel.debug));
    properties.add(EnumProperty<DSNavBarThemeData>(
        'navBarData', navBarThemeData,
        defaultValue: defaultData.navBarThemeData,
        level: DiagnosticLevel.debug));
  }
}
