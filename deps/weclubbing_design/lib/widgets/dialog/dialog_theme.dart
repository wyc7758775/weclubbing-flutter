part of 'dialog.dart';

/// 对话框主题数据
@immutable
class DSDialogThemeData with Diagnosticable {
  /// 构造
  const DSDialogThemeData({
    this.backgroundColor,
    this.borderRadius,
    this.width,
    this.minHeight,
    this.titleTextStyle,
    this.messageTextStyle,
    this.labelTextStyle,
    this.canceTextStyle,
    this.confirmTextStyle,
    this.titleHeight,
    this.buttonHeight,
    this.buttonActiveColor,
    this.borderWidth,
    this.borderColor,
    this.buttonSplitHeight,
    this.buttonSplitColor,
    this.titlePadding,
    this.contentPadding,
    this.labelPadding,
  });

  /// 亮色
  const DSDialogThemeData.light({
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.borderRadius = 12,
    this.width = 280,
    this.minHeight = 160,
    this.titleTextStyle = const TextStyle(
      debugLabel: 'DSDialogThemeData.light titleTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w600,
      color: wbTypographyLightColor,
    ),
    this.messageTextStyle = const TextStyle(
      debugLabel: 'DSDialogThemeData.light messageTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: wbTypographyLightColor,
    ),
    this.labelTextStyle = const TextStyle(
      debugLabel: 'DSDialogThemeData.light labelTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: Color(0xFF858C96),
    ),
    this.canceTextStyle = const TextStyle(
      debugLabel: 'DSDialogThemeData.light canceTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFF27292B),
    ),
    this.confirmTextStyle = const TextStyle(
      debugLabel: 'DSDialogThemeData.light confirmTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFF2E6DFF),
    ),
    this.titleHeight = 64,
    this.buttonHeight = 44,
    this.buttonActiveColor = const Color(0xFFF1F2F5),
    this.borderWidth = 1,
    this.borderColor = const Color(0xFFF1F2F5),
    this.buttonSplitHeight = 20,
    this.buttonSplitColor = const Color(0xFFF1F2F5),
    this.titlePadding = const EdgeInsets.all(20),
    this.contentPadding =
        const EdgeInsets.only(left: 20, right: 20, bottom: 20),
    this.labelPadding = const EdgeInsets.only(top: 12),
  });

  /// 暗色
  const DSDialogThemeData.dark({
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.borderRadius = 12,
    this.width = 280,
    this.minHeight = 160,
    this.titleTextStyle = const TextStyle(
      debugLabel: 'DSDialogThemeData.dark titleTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w600,
      color: wbTypographyDarkColor,
    ),
    this.messageTextStyle = const TextStyle(
      debugLabel: 'DSDialogThemeData.dark messageTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: wbTypographyDarkColor,
    ),
    this.labelTextStyle = const TextStyle(
      debugLabel: 'DSDialogThemeData.dark labelTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: Color(0xFF858C96),
    ),
    this.canceTextStyle = const TextStyle(
      debugLabel: 'DSDialogThemeData.dark canceTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFF27292B),
    ),
    this.confirmTextStyle = const TextStyle(
      debugLabel: 'DSDialogThemeData.dark confirmTextStyle',
      package: wbTypographyFontPackage,
      fontFamily: wbTypographyFontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Color(0xFF2E6DFF),
    ),
    this.titleHeight = 64,
    this.buttonHeight = 44,
    this.buttonActiveColor = const Color(0xFFF1F2F5),
    this.borderWidth = 0.5,
    this.borderColor = const Color(0xFFF1F2F5),
    this.buttonSplitHeight = 20,
    this.buttonSplitColor = const Color(0xFFF1F2F5),
    this.titlePadding = const EdgeInsets.all(20),
    this.contentPadding =
        const EdgeInsets.only(left: 20, right: 20, bottom: 20),
    this.labelPadding = const EdgeInsets.only(top: 12),
  });

  /// 背景颜色
  final Color? backgroundColor;

  /// 圆角大小
  final double? borderRadius;

  /// 宽度
  final double? width;

  /// 最小高度
  final double? minHeight;

  /// 标题文本样式
  final TextStyle? titleTextStyle;

  /// 消息文本样式
  final TextStyle? messageTextStyle;

  /// 说明文本样式
  final TextStyle? labelTextStyle;

  /// 取消文本样式
  final TextStyle? canceTextStyle;

  /// 确认文本样式
  final TextStyle? confirmTextStyle;

  /// 标题高度
  final double? titleHeight;

  /// 按钮高度
  final double? buttonHeight;

  /// 按钮高亮颜色
  final Color? buttonActiveColor;

  /// 边框宽度
  final double? borderWidth;

  /// 边框颜色
  final Color? borderColor;

  /// 按钮边框高度
  final double? buttonSplitHeight;

  /// 按钮边框颜色
  final Color? buttonSplitColor;

  /// 标题文本内间距
  final EdgeInsets? titlePadding;

  /// 消息与说明文本内间距
  final EdgeInsets? contentPadding;

  /// 说明文本内间距
  final EdgeInsets? labelPadding;

  /// 复制
  DSDialogThemeData copyWith({
    Color? backgroundColor,
    double? borderRadius,
    double? width,
    double? minHeight,
    TextStyle? titleTextStyle,
    TextStyle? messageTextStyle,
    TextStyle? labelTextStyle,
    TextStyle? canceTextStyle,
    TextStyle? confirmTextStyle,
    double? titleHeight,
    double? buttonHeight,
    Color? buttonActiveColor,
    double? borderWidth,
    Color? borderColor,
    double? buttonSplitHeight,
    Color? buttonSplitColor,
    EdgeInsets? titlePadding,
    EdgeInsets? contentPadding,
    EdgeInsets? labelPadding,
  }) {
    return DSDialogThemeData(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderRadius: borderRadius ?? this.borderRadius,
      width: width ?? this.width,
      minHeight: minHeight ?? this.minHeight,
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
      messageTextStyle: messageTextStyle ?? this.messageTextStyle,
      labelTextStyle: labelTextStyle ?? this.labelTextStyle,
      canceTextStyle: canceTextStyle ?? this.canceTextStyle,
      confirmTextStyle: confirmTextStyle ?? this.confirmTextStyle,
      titleHeight: titleHeight ?? this.titleHeight,
      buttonHeight: buttonHeight ?? this.buttonHeight,
      buttonActiveColor: buttonActiveColor ?? this.buttonActiveColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      buttonSplitHeight: buttonSplitHeight ?? this.buttonSplitHeight,
      buttonSplitColor: buttonSplitColor ?? this.buttonSplitColor,
      titlePadding: titlePadding ?? this.titlePadding,
      contentPadding: contentPadding ?? this.contentPadding,
      labelPadding: labelPadding ?? this.labelPadding,
    );
  }

  /// 合并
  DSDialogThemeData merge(DSDialogThemeData? other) {
    return copyWith(
      backgroundColor: other?.backgroundColor,
      borderRadius: other?.borderRadius,
      width: other?.width,
      minHeight: other?.minHeight,
      titleTextStyle: other?.titleTextStyle,
      messageTextStyle: other?.messageTextStyle,
      labelTextStyle: other?.labelTextStyle,
      canceTextStyle: other?.canceTextStyle,
      confirmTextStyle: other?.confirmTextStyle,
      titleHeight: other?.titleHeight,
      buttonHeight: other?.buttonHeight,
      buttonActiveColor: other?.buttonActiveColor,
      borderWidth: other?.borderWidth,
      borderColor: other?.borderColor,
      buttonSplitHeight: other?.buttonSplitHeight,
      buttonSplitColor: other?.buttonSplitColor,
      titlePadding: other?.titlePadding,
      contentPadding: other?.contentPadding,
      labelPadding: other?.labelPadding,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSDialogThemeData lerp(
      DSDialogThemeData? a, DSDialogThemeData? b, double t) {
    return DSDialogThemeData(
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      borderRadius: lerpDouble(a?.borderRadius, b?.borderRadius, t),
      width: lerpDouble(a?.width, b?.width, t),
      minHeight: lerpDouble(a?.minHeight, b?.minHeight, t),
      titleTextStyle: TextStyle.lerp(a?.titleTextStyle, b?.titleTextStyle, t),
      messageTextStyle:
          TextStyle.lerp(a?.messageTextStyle, b?.messageTextStyle, t),
      labelTextStyle: TextStyle.lerp(a?.labelTextStyle, b?.labelTextStyle, t),
      canceTextStyle: TextStyle.lerp(a?.canceTextStyle, b?.canceTextStyle, t),
      confirmTextStyle:
          TextStyle.lerp(a?.confirmTextStyle, b?.confirmTextStyle, t),
      titleHeight: lerpDouble(a?.titleHeight, b?.titleHeight, t),
      buttonHeight: lerpDouble(a?.buttonHeight, b?.buttonHeight, t),
      buttonActiveColor:
          Color.lerp(a?.buttonActiveColor, b?.buttonActiveColor, t),
      borderWidth: lerpDouble(a?.borderWidth, b?.borderWidth, t),
      borderColor: Color.lerp(a?.borderColor, b?.borderColor, t),
      buttonSplitHeight:
          lerpDouble(a?.buttonSplitHeight, b?.buttonSplitHeight, t),
      buttonSplitColor: Color.lerp(a?.buttonSplitColor, b?.buttonSplitColor, t),
      titlePadding: EdgeInsets.lerp(a?.titlePadding, b?.titlePadding, t),
      contentPadding: EdgeInsets.lerp(a?.contentPadding, b?.contentPadding, t),
      labelPadding: EdgeInsets.lerp(a?.labelPadding, b?.labelPadding, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      backgroundColor,
      borderRadius,
      width,
      minHeight,
      titleTextStyle,
      messageTextStyle,
      labelTextStyle,
      canceTextStyle,
      confirmTextStyle,
      titleHeight,
      buttonHeight,
      buttonActiveColor,
      borderWidth,
      borderColor,
      buttonSplitHeight,
      buttonSplitColor,
      titlePadding,
      contentPadding,
      labelPadding,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSDialogThemeData &&
        other.backgroundColor == backgroundColor &&
        other.borderRadius == borderRadius &&
        other.width == width &&
        other.minHeight == minHeight &&
        other.titleTextStyle == titleTextStyle &&
        other.messageTextStyle == messageTextStyle &&
        other.labelTextStyle == labelTextStyle &&
        other.canceTextStyle == canceTextStyle &&
        other.confirmTextStyle == confirmTextStyle &&
        other.titleHeight == titleHeight &&
        other.buttonHeight == buttonHeight &&
        other.buttonActiveColor == buttonActiveColor &&
        other.borderWidth == borderWidth &&
        other.borderColor == borderColor &&
        other.buttonSplitHeight == buttonSplitHeight &&
        other.buttonSplitColor == buttonSplitColor &&
        other.titlePadding == titlePadding &&
        other.contentPadding == contentPadding &&
        other.labelPadding == labelPadding;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderRadius', borderRadius,
        defaultValue: null));
    properties
        .add(DiagnosticsProperty<double>('width', width, defaultValue: null));
    properties.add(DiagnosticsProperty<double>('minHeight', minHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'titleTextStyle', titleTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'messageTextStyle', messageTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'labelTextStyle', labelTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'canceTextStyle', canceTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>(
        'confirmTextStyle', confirmTextStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('titleHeight', titleHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('buttonHeight', buttonHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonActiveColor', buttonActiveColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderWidth', borderWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('borderColor', borderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'buttonSplitHeight', buttonSplitHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'buttonSplitColor', buttonSplitColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('titlePadding', titlePadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'contentPadding', contentPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>('labelPadding', labelPadding,
        defaultValue: null));
  }
}

/// 对话框主题
class DSDialogTheme extends InheritedTheme {
  /// 构造
  const DSDialogTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSDialogThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSDialogTheme.of(context).merge(data);
        return DSDialogTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSDialogThemeData data;

  /// 上下文主题数据
  static DSDialogThemeData of(BuildContext context) {
    final DSDialogTheme? dialogTheme =
        context.dependOnInheritedWidgetOfExactType<DSDialogTheme>();
    return dialogTheme?.data ?? DSTheme.of(context).dialogThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSDialogTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSDialogTheme oldWidget) => data != oldWidget.data;
}
