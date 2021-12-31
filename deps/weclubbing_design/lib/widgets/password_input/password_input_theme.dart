part of 'password_input.dart';

/// 设计规范-组件规范-密码输入框规范
class DSPasswordInputThemeData {
  /// 构造
  DSPasswordInputThemeData({
    this.passwordInputHeight,
    this.passwordInputGutter,
    this.passwordInputTextStyle,
    this.passwordInputBorderWidth,
    this.passwordInputBorderColor,
    this.passwordInputBorderRadius,
    this.passwordInputBackgroundColor,
    this.passwordInputCursorColor,
    this.passwordInputCursorWidth,
    this.passwordInputCursorHeight,
    this.passwordInputCursorFadeInDuration,
    this.passwordInputCursorFadeOutDuration,
    this.passwordInputCursorFadeWaitForStarDuration,
  });

  /// 亮色
  const DSPasswordInputThemeData.light({
    this.passwordInputHeight = 64.0,
    this.passwordInputGutter = 0.0,
    this.passwordInputTextStyle = const TextStyle(
      fontSize: 16.0,
      color: Color(0xFF000000),
    ),
    this.passwordInputBorderWidth = 1.0,
    this.passwordInputBorderColor = const Color(0xFF000000),
    this.passwordInputBorderRadius = 8.0,
    this.passwordInputBackgroundColor = const Color(0xFFFFFFFF),
    this.passwordInputCursorColor = const Color(0xFF000000),
    this.passwordInputCursorWidth = 2.0,
    this.passwordInputCursorHeight = 16.0,
    this.passwordInputCursorFadeInDuration = const Duration(milliseconds: 200),
    this.passwordInputCursorFadeOutDuration = const Duration(milliseconds: 200),
    this.passwordInputCursorFadeWaitForStarDuration =
        const Duration(milliseconds: 200),
  });

  /// 暗色
  const DSPasswordInputThemeData.dark({
    this.passwordInputHeight = 64.0,
    this.passwordInputGutter = 0.0,
    this.passwordInputTextStyle = const TextStyle(
      fontSize: 16.0,
      color: Color(0xFF000000),
    ),
    this.passwordInputBorderWidth = 1.0,
    this.passwordInputBorderColor = const Color(0xFF000000),
    this.passwordInputBorderRadius = 8.0,
    this.passwordInputBackgroundColor = const Color(0xFFFFFFFF),
    this.passwordInputCursorColor = const Color(0xFF000000),
    this.passwordInputCursorWidth = 2.0,
    this.passwordInputCursorHeight = 16.0,
    this.passwordInputCursorFadeInDuration = const Duration(milliseconds: 200),
    this.passwordInputCursorFadeOutDuration = const Duration(milliseconds: 200),
    this.passwordInputCursorFadeWaitForStarDuration =
        const Duration(milliseconds: 200),
  });

  /// 高度
  final double? passwordInputHeight;

  /// 间距
  final double? passwordInputGutter;

  /// 文本样式
  final TextStyle? passwordInputTextStyle;

  /// 文本行

  /// 边框宽度
  final double? passwordInputBorderWidth;

  /// 边框颜色
  final Color? passwordInputBorderColor;

  /// 圆角
  final double? passwordInputBorderRadius;

  /// 背景颜色
  final Color? passwordInputBackgroundColor;

  /// 光标颜色
  final Color? passwordInputCursorColor;

  /// 光标宽度
  final double? passwordInputCursorWidth;

  /// 光标高度
  final double? passwordInputCursorHeight;

  /// 光标渐入动画时间
  final Duration? passwordInputCursorFadeInDuration;

  /// 光标渐出动画时间
  final Duration? passwordInputCursorFadeOutDuration;

  /// 光标渐入渐出等待时间
  final Duration? passwordInputCursorFadeWaitForStarDuration;

  /// 复制
  DSPasswordInputThemeData copyWith({
    double? passwordInputHeight,
    double? passwordInputGutter,
    TextStyle? passwordInputTextStyle,
    double? passwordInputBorderWidth,
    Color? passwordInputBorderColor,
    double? passwordInputBorderRadius,
    Color? passwordInputBackgroundColor,
    Color? passwordInputCursorColor,
    double? passwordInputCursorWidth,
    double? passwordInputCursorHeight,
    Duration? passwordInputCursorFadeInDuration,
    Duration? passwordInputCursorFadeOutDuration,
    Duration? passwordInputCursorFadeWaitForStarDuration,
  }) {
    return DSPasswordInputThemeData(
      passwordInputHeight: passwordInputHeight ?? this.passwordInputHeight,
      passwordInputGutter: passwordInputGutter ?? this.passwordInputGutter,
      passwordInputTextStyle:
          passwordInputTextStyle ?? this.passwordInputTextStyle,
      passwordInputBorderWidth:
          passwordInputBorderWidth ?? this.passwordInputBorderWidth,
      passwordInputBorderColor:
          passwordInputBorderColor ?? this.passwordInputBorderColor,
      passwordInputBorderRadius:
          passwordInputBorderRadius ?? this.passwordInputBorderRadius,
      passwordInputBackgroundColor:
          passwordInputBackgroundColor ?? this.passwordInputBackgroundColor,
      passwordInputCursorColor:
          passwordInputCursorColor ?? this.passwordInputCursorColor,
      passwordInputCursorWidth:
          passwordInputCursorWidth ?? this.passwordInputCursorWidth,
      passwordInputCursorHeight:
          passwordInputCursorHeight ?? this.passwordInputCursorHeight,
      passwordInputCursorFadeInDuration: passwordInputCursorFadeInDuration ??
          this.passwordInputCursorFadeInDuration,
      passwordInputCursorFadeOutDuration: passwordInputCursorFadeOutDuration ??
          this.passwordInputCursorFadeOutDuration,
      passwordInputCursorFadeWaitForStarDuration:
          passwordInputCursorFadeWaitForStarDuration ??
              this.passwordInputCursorFadeWaitForStarDuration,
    );
  }

  /// 合并
  DSPasswordInputThemeData merge(DSPasswordInputThemeData? other) {
    return copyWith(
      passwordInputHeight: other?.passwordInputHeight,
      passwordInputGutter: other?.passwordInputGutter,
      passwordInputTextStyle: other?.passwordInputTextStyle,
      passwordInputBorderWidth: other?.passwordInputBorderWidth,
      passwordInputBorderColor: other?.passwordInputBorderColor,
      passwordInputBorderRadius: other?.passwordInputBorderRadius,
      passwordInputBackgroundColor: other?.passwordInputBackgroundColor,
      passwordInputCursorColor: other?.passwordInputCursorColor,
      passwordInputCursorWidth: other?.passwordInputCursorWidth,
      passwordInputCursorHeight: other?.passwordInputCursorHeight,
      passwordInputCursorFadeInDuration:
          other?.passwordInputCursorFadeInDuration,
      passwordInputCursorFadeOutDuration:
          other?.passwordInputCursorFadeOutDuration,
      passwordInputCursorFadeWaitForStarDuration:
          other?.passwordInputCursorFadeWaitForStarDuration,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSPasswordInputThemeData lerp(
      DSPasswordInputThemeData? a, DSPasswordInputThemeData? b, double t) {
    return DSPasswordInputThemeData(
      passwordInputHeight:
          lerpDouble(a?.passwordInputHeight, b?.passwordInputHeight, t),
      passwordInputGutter:
          lerpDouble(a?.passwordInputGutter, b?.passwordInputGutter, t),
      passwordInputTextStyle: TextStyle.lerp(
          a?.passwordInputTextStyle, b?.passwordInputTextStyle, t),
      passwordInputBorderWidth: lerpDouble(
          a?.passwordInputBorderWidth, b?.passwordInputBorderWidth, t),
      passwordInputBorderColor: Color.lerp(
          a?.passwordInputBorderColor, b?.passwordInputBorderColor, t),
      passwordInputBorderRadius: lerpDouble(
          a?.passwordInputBorderRadius, b?.passwordInputBorderRadius, t),
      passwordInputBackgroundColor: Color.lerp(
          a?.passwordInputBackgroundColor, b?.passwordInputBackgroundColor, t),
      passwordInputCursorColor: Color.lerp(
          a?.passwordInputCursorColor, b?.passwordInputCursorColor, t),
      passwordInputCursorWidth: lerpDouble(
          a?.passwordInputCursorWidth, b?.passwordInputCursorWidth, t),
      passwordInputCursorHeight: lerpDouble(
          a?.passwordInputCursorHeight, b?.passwordInputCursorHeight, t),
      // passwordInputCursorFadeInDuration: Duration.lerp(
      //     a?.passwordInputCursorFadeInDuration,
      //     b?.passwordInputCursorFadeInDuration,
      //     t),
      // passwordInputCursorFadeOutDuration: Duration.lerp(
      //     a?.passwordInputCursorFadeOutDuration,
      //     b?.passwordInputCursorFadeOutDuration,
      //     t),
      // passwordInputCursorFadeWaitForStarDuration: Duration.lerp(
      //     a?.passwordInputCursorFadeWaitForStarDuration,
      //     b?.passwordInputCursorFadeWaitForStarDuration,
      //     t),
    );
  }

  /// 属性值
  T? keyValue<T>(String key) {
    final map = toMap();
    if (map.containsKey(key) && map[key] is T) {
      return map[key] as T;
    }
    return null;
  }

  /// 序列化
  Map<String, dynamic> toMap() => <String, dynamic>{
        "passwordInputHeight": passwordInputHeight,
        "passwordInputGutter": passwordInputGutter,
        "passwordInputTextStyle": passwordInputTextStyle,
        "passwordInputBorderWidth": passwordInputBorderWidth,
        "passwordInputBorderColor": passwordInputBorderColor,
        "passwordInputBorderRadius": passwordInputBorderRadius,
        "passwordInputBackgroundColor": passwordInputBackgroundColor,
        "passwordInputCursorColor": passwordInputCursorColor,
        "passwordInputCursorWidth": passwordInputCursorWidth,
        "passwordInputCursorHeight": passwordInputCursorHeight,
        "passwordInputCursorFadeInDuration": passwordInputCursorFadeInDuration,
        "passwordInputCursorFadeOutDuration":
            passwordInputCursorFadeOutDuration,
        "passwordInputCursorFadeWaitForStarDuration":
            passwordInputCursorFadeWaitForStarDuration,
      };
}

/// 导航栏主题
class DSPasswordInputTheme extends InheritedTheme {
  /// 构造
  const DSPasswordInputTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSPasswordInputThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSPasswordInputTheme.of(context).merge(data);
        return DSPasswordInputTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSPasswordInputThemeData data;

  /// 上下文主题数据
  static DSPasswordInputThemeData of(BuildContext context) {
    final DSPasswordInputTheme? passwordInputheme =
        context.dependOnInheritedWidgetOfExactType<DSPasswordInputTheme>();
    return passwordInputheme?.data ??
        DSTheme.of(context).passwordInputThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSPasswordInputTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSPasswordInputTheme oldWidget) =>
      data != oldWidget.data;
}
