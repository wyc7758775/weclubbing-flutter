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
    this.titleColor,
    this.titleFontSize,
    this.messageColor,
    this.messageFontSize,
    this.labelColor,
    this.labelFontSize,
    this.cancelButtonColor,
    this.cancelButtonFontSize,
    this.confirmButtonColor,
    this.confirmButtonFontSize,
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
    this.titleColor = const Color(0xFF27292B),
    this.titleFontSize = 15,
    this.messageColor = const Color(0xFF27292B),
    this.messageFontSize = 14,
    this.labelColor = const Color(0xFF858C96),
    this.labelFontSize = 13,
    this.cancelButtonColor = const Color(0xFF27292B),
    this.cancelButtonFontSize = 14,
    this.confirmButtonColor = const Color(0xFF2E6DFF),
    this.confirmButtonFontSize = 14,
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
    this.titleColor = const Color(0xFF27292B),
    this.titleFontSize = 15,
    this.messageColor = const Color(0xFF27292B),
    this.messageFontSize = 14,
    this.labelColor = const Color(0xFF858C96),
    this.labelFontSize = 13,
    this.cancelButtonColor = const Color(0xFF27292B),
    this.cancelButtonFontSize = 14,
    this.confirmButtonColor = const Color(0xFF2E6DFF),
    this.confirmButtonFontSize = 14,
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

  /// 标题文本颜色
  final Color? titleColor;

  /// 标题文本大小
  final double? titleFontSize;

  /// 消息文本颜色
  final Color? messageColor;

  /// 消息文本大小
  final double? messageFontSize;

  /// 说明文本颜色
  final Color? labelColor;

  /// 说明文本大小
  final double? labelFontSize;

  /// 取消文本颜色
  final Color? cancelButtonColor;

  /// 取消文本大小
  final double? cancelButtonFontSize;

  /// 确认文本颜色
  final Color? confirmButtonColor;

  /// 确认文本大小
  final double? confirmButtonFontSize;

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
  final EdgeInsetsGeometry? titlePadding;

  /// 消息与说明文本内间距
  final EdgeInsetsGeometry? contentPadding;

  /// 说明文本内间距
  final EdgeInsetsGeometry? labelPadding;

  /// 复制
  DSDialogThemeData copyWith({
    Color? backgroundColor,
    double? borderRadius,
    double? width,
    double? minHeight,
    Color? titleColor,
    double? titleFontSize,
    Color? messageColor,
    double? messageFontSize,
    Color? labelColor,
    double? labelFontSize,
    Color? cancelButtonColor,
    double? cancelButtonFontSize,
    Color? confirmButtonColor,
    double? confirmButtonFontSize,
    double? titleHeight,
    double? buttonHeight,
    Color? buttonActiveColor,
    double? borderWidth,
    Color? borderColor,
    double? buttonSplitHeight,
    Color? buttonSplitColor,
    EdgeInsetsGeometry? titlePadding,
    EdgeInsetsGeometry? contentPadding,
    EdgeInsetsGeometry? labelPadding,
  }) {
    return DSDialogThemeData(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderRadius: borderRadius ?? this.borderRadius,
      width: width ?? this.width,
      minHeight: minHeight ?? this.minHeight,
      titleColor: titleColor ?? this.titleColor,
      titleFontSize: titleFontSize ?? this.titleFontSize,
      messageColor: messageColor ?? this.messageColor,
      messageFontSize: messageFontSize ?? this.messageFontSize,
      labelColor: labelColor ?? this.labelColor,
      labelFontSize: labelFontSize ?? this.labelFontSize,
      cancelButtonColor: cancelButtonColor ?? this.cancelButtonColor,
      cancelButtonFontSize: cancelButtonFontSize ?? this.cancelButtonFontSize,
      confirmButtonColor: confirmButtonColor ?? this.confirmButtonColor,
      confirmButtonFontSize:
          confirmButtonFontSize ?? this.confirmButtonFontSize,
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
      titleColor: other?.titleColor,
      titleFontSize: other?.titleFontSize,
      messageColor: other?.messageColor,
      messageFontSize: other?.messageFontSize,
      labelColor: other?.labelColor,
      labelFontSize: other?.labelFontSize,
      cancelButtonColor: other?.cancelButtonColor,
      cancelButtonFontSize: other?.cancelButtonFontSize,
      confirmButtonColor: other?.confirmButtonColor,
      confirmButtonFontSize: other?.confirmButtonFontSize,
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
  static DSDialogThemeData lerp(
      DSDialogThemeData? a, DSDialogThemeData? b, double t) {
    return DSDialogThemeData(
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      borderRadius: lerpDouble(a?.borderRadius, b?.borderRadius, t),
      width: lerpDouble(a?.width, b?.width, t),
      minHeight: lerpDouble(a?.minHeight, b?.minHeight, t),
      titleColor: Color.lerp(a?.titleColor, b?.titleColor, t),
      titleFontSize: lerpDouble(a?.titleFontSize, b?.titleFontSize, t),
      messageColor: Color.lerp(a?.messageColor, b?.messageColor, t),
      messageFontSize: lerpDouble(a?.messageFontSize, b?.messageFontSize, t),
      labelColor: Color.lerp(a?.labelColor, b?.labelColor, t),
      labelFontSize: lerpDouble(a?.labelFontSize, b?.labelFontSize, t),
      cancelButtonColor:
          Color.lerp(a?.cancelButtonColor, b?.cancelButtonColor, t),
      cancelButtonFontSize:
          lerpDouble(a?.cancelButtonFontSize, b?.cancelButtonFontSize, t),
      confirmButtonColor:
          Color.lerp(a?.confirmButtonColor, b?.confirmButtonColor, t),
      confirmButtonFontSize:
          lerpDouble(a?.confirmButtonFontSize, b?.confirmButtonFontSize, t),
      titleHeight: lerpDouble(a?.titleHeight, b?.titleHeight, t),
      buttonHeight: lerpDouble(a?.buttonHeight, b?.buttonHeight, t),
      buttonActiveColor:
          Color.lerp(a?.buttonActiveColor, b?.buttonActiveColor, t),
      borderWidth: lerpDouble(a?.borderWidth, b?.borderWidth, t),
      borderColor: Color.lerp(a?.borderColor, b?.borderColor, t),
      buttonSplitHeight:
          lerpDouble(a?.buttonSplitHeight, b?.buttonSplitHeight, t),
      buttonSplitColor: Color.lerp(a?.buttonSplitColor, b?.buttonSplitColor, t),
      titlePadding:
          EdgeInsetsGeometry.lerp(a?.titlePadding, b?.titlePadding, t),
      contentPadding:
          EdgeInsetsGeometry.lerp(a?.contentPadding, b?.contentPadding, t),
      labelPadding:
          EdgeInsetsGeometry.lerp(a?.labelPadding, b?.labelPadding, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      backgroundColor,
      borderRadius,
      width,
      minHeight,
      titleColor,
      titleFontSize,
      messageColor,
      messageFontSize,
      labelColor,
      labelFontSize,
      cancelButtonColor,
      cancelButtonFontSize,
      confirmButtonColor,
      confirmButtonFontSize,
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
        other.titleColor == titleColor &&
        other.titleFontSize == titleFontSize &&
        other.messageColor == messageColor &&
        other.messageFontSize == messageFontSize &&
        other.labelColor == labelColor &&
        other.labelFontSize == labelFontSize &&
        other.cancelButtonColor == cancelButtonColor &&
        other.cancelButtonFontSize == cancelButtonFontSize &&
        other.confirmButtonColor == confirmButtonColor &&
        other.confirmButtonFontSize == confirmButtonFontSize &&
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
    properties.add(DiagnosticsProperty<Color>('titleColor', titleColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('titleFontSize', titleFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('messageColor', messageColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'messageFontSize', messageFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('labelColor', labelColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('labelFontSize', labelFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'cancelButtonColor', cancelButtonColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'cancelButtonFontSize', cancelButtonFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'confirmButtonColor', confirmButtonColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'confirmButtonFontSize', confirmButtonFontSize,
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
    properties.add(DiagnosticsProperty<EdgeInsetsGeometry>(
        'titlePadding', titlePadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsetsGeometry>(
        'contentPadding', contentPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsetsGeometry>(
        'labelPadding', labelPadding,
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
