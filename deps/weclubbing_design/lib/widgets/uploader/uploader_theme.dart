part of 'uploader.dart';

/// 文件上传主题数据
@immutable
class DSUploaderThemeData with Diagnosticable {
  /// 构造
  const DSUploaderThemeData({
    this.uploaderBackgroundColor,
    this.uploaderBorderRadius,
    this.uploaderIconSize,
    this.uploaderIconColor,
    this.uploaderTextColor,
    this.uploaderTextFontSize,
    this.uploaderUploadInactiveBackgroundColor,
    this.uploaderUploadActiveBackgroundColor,
    this.uploaderDeleteIconColor,
    this.uploaderDeleteIconSize,
    this.uploaderDeleteBorderRadius,
    this.uploaderDeleteBackgroundColor,
    this.uploaderMaskTextColor,
    this.uploaderMaskTextFontSize,
    this.uploaderMaskIconColor,
    this.uploaderMaskIconSize,
    this.uploaderMaskBackgroundColor,
    this.uploaderLoadingIconSize,
    this.uploaderLoadingIconColor,
    this.uploaderDisabledOpacity,
  });

  /// 亮色
  const DSUploaderThemeData.light({
    this.uploaderBackgroundColor = Colors.transparent,
    this.uploaderBorderRadius = const BorderRadius.all(Radius.circular(12)),
    this.uploaderIconSize = 32,
    this.uploaderIconColor = const Color(0xFFABB1B8),
    this.uploaderTextColor = const Color(0xFFABB1B8),
    this.uploaderTextFontSize = 14,
    this.uploaderUploadInactiveBackgroundColor = Colors.white,
    this.uploaderUploadActiveBackgroundColor = Colors.white,
    this.uploaderDeleteIconColor = Colors.white,
    this.uploaderDeleteIconSize = 16,
    this.uploaderDeleteBorderRadius = const BorderRadius.only(
        topRight: Radius.circular(12), bottomLeft: Radius.circular(12)),
    this.uploaderDeleteBackgroundColor = const Color(0xcb000000),
    this.uploaderMaskTextColor = Colors.white,
    this.uploaderMaskTextFontSize = 12,
    this.uploaderMaskIconColor = Colors.white,
    this.uploaderMaskIconSize = 24,
    this.uploaderMaskBackgroundColor = const Color(0x99000000),
    this.uploaderLoadingIconSize = 32,
    this.uploaderLoadingIconColor = Colors.white,
    this.uploaderDisabledOpacity = 1,
  });

  /// 暗色
  const DSUploaderThemeData.dark({
    this.uploaderBackgroundColor = Colors.transparent,
    this.uploaderBorderRadius = const BorderRadius.all(Radius.circular(12)),
    this.uploaderIconSize = 32,
    this.uploaderIconColor = const Color(0xFFABB1B8),
    this.uploaderTextColor = const Color(0xFFABB1B8),
    this.uploaderTextFontSize = 14,
    this.uploaderUploadInactiveBackgroundColor = Colors.white,
    this.uploaderUploadActiveBackgroundColor = Colors.white,
    this.uploaderDeleteIconColor = Colors.white,
    this.uploaderDeleteIconSize = 16,
    this.uploaderDeleteBorderRadius = const BorderRadius.only(
        topRight: Radius.circular(12), bottomLeft: Radius.circular(12)),
    this.uploaderDeleteBackgroundColor = const Color(0xcb000000),
    this.uploaderMaskTextColor = Colors.white,
    this.uploaderMaskTextFontSize = 12,
    this.uploaderMaskIconColor = Colors.white,
    this.uploaderMaskIconSize = 24,
    this.uploaderMaskBackgroundColor = const Color(0x99000000),
    this.uploaderLoadingIconSize = 32,
    this.uploaderLoadingIconColor = Colors.white,
    this.uploaderDisabledOpacity = 1,
  });

  /// 上传项大小
  final Color? uploaderBackgroundColor;

  /// 上传项圆角
  final BorderRadius? uploaderBorderRadius;

  /// 上传图标大小
  final double? uploaderIconSize;

  /// 上传图标颜色
  final Color? uploaderIconColor;

  /// 上传文字颜色
  final Color? uploaderTextColor;

  /// 上传文字大小
  final double? uploaderTextFontSize;

  /// 上传区域背景颜色
  final Color? uploaderUploadInactiveBackgroundColor;

  /// 上传点击背景颜色
  final Color? uploaderUploadActiveBackgroundColor;

  /// 删除按钮背景颜色
  final Color? uploaderDeleteIconColor;

  /// 删除按钮颜色
  final double? uploaderDeleteIconSize;

  /// 删除按钮圆角
  final BorderRadius? uploaderDeleteBorderRadius;

  /// 删除按钮背景颜色
  final Color? uploaderDeleteBackgroundColor;

  /// 上传遮罩文字颜色
  final Color? uploaderMaskTextColor;

  /// 上传遮罩文字大小
  final double? uploaderMaskTextFontSize;

  /// 上传遮罩图标颜色
  final Color? uploaderMaskIconColor;

  /// 上传遮罩图标大小
  final double? uploaderMaskIconSize;

  /// 上传遮罩背景颜色
  final Color? uploaderMaskBackgroundColor;

  /// 上传图标大小
  final double? uploaderLoadingIconSize;

  /// 上传图标颜色
  final Color? uploaderLoadingIconColor;

  /// 禁用上传透明度
  final double? uploaderDisabledOpacity;

  /// 复制
  DSUploaderThemeData copyWith({
    Color? uploaderBackgroundColor,
    BorderRadius? uploaderBorderRadius,
    double? uploaderIconSize,
    Color? uploaderIconColor,
    Color? uploaderTextColor,
    double? uploaderTextFontSize,
    Color? uploaderUploadInactiveBackgroundColor,
    Color? uploaderUploadActiveBackgroundColor,
    Color? uploaderDeleteIconColor,
    double? uploaderDeleteIconSize,
    BorderRadius? uploaderDeleteBorderRadius,
    Color? uploaderDeleteBackgroundColor,
    Color? uploaderMaskTextColor,
    double? uploaderMaskTextFontSize,
    Color? uploaderMaskBackgroundColor,
    Color? uploaderMaskIconColor,
    double? uploaderMaskIconSize,
    double? uploaderLoadingIconSize,
    Color? uploaderLoadingIconColor,
    double? uploaderDisabledOpacity,
  }) {
    return DSUploaderThemeData(
      uploaderBackgroundColor:
          uploaderBackgroundColor ?? this.uploaderBackgroundColor,
      uploaderBorderRadius: uploaderBorderRadius ?? this.uploaderBorderRadius,
      uploaderIconSize: uploaderIconSize ?? this.uploaderIconSize,
      uploaderIconColor: uploaderIconColor ?? this.uploaderIconColor,
      uploaderTextColor: uploaderTextColor ?? this.uploaderTextColor,
      uploaderTextFontSize: uploaderTextFontSize ?? this.uploaderTextFontSize,
      uploaderUploadInactiveBackgroundColor:
          uploaderUploadInactiveBackgroundColor ??
              this.uploaderUploadInactiveBackgroundColor,
      uploaderUploadActiveBackgroundColor:
          uploaderUploadActiveBackgroundColor ??
              this.uploaderUploadActiveBackgroundColor,
      uploaderDeleteIconColor:
          uploaderDeleteIconColor ?? this.uploaderDeleteIconColor,
      uploaderDeleteIconSize:
          uploaderDeleteIconSize ?? this.uploaderDeleteIconSize,
      uploaderDeleteBorderRadius:
          uploaderDeleteBorderRadius ?? this.uploaderDeleteBorderRadius,
      uploaderDeleteBackgroundColor:
          uploaderDeleteBackgroundColor ?? this.uploaderDeleteBackgroundColor,
      uploaderMaskTextColor:
          uploaderMaskTextColor ?? this.uploaderMaskTextColor,
      uploaderMaskTextFontSize:
          uploaderMaskTextFontSize ?? this.uploaderMaskTextFontSize,
      uploaderMaskIconColor:
          uploaderMaskIconColor ?? this.uploaderMaskIconColor,
      uploaderMaskIconSize: uploaderMaskIconSize ?? this.uploaderMaskIconSize,
      uploaderMaskBackgroundColor:
          uploaderMaskBackgroundColor ?? this.uploaderMaskBackgroundColor,
      uploaderLoadingIconSize:
          uploaderLoadingIconSize ?? this.uploaderLoadingIconSize,
      uploaderLoadingIconColor:
          uploaderLoadingIconColor ?? this.uploaderLoadingIconColor,
      uploaderDisabledOpacity:
          uploaderDisabledOpacity ?? this.uploaderDisabledOpacity,
    );
  }

  /// 合并
  DSUploaderThemeData merge(DSUploaderThemeData? other) {
    return copyWith(
      uploaderBackgroundColor: other?.uploaderBackgroundColor,
      uploaderBorderRadius: other?.uploaderBorderRadius,
      uploaderIconSize: other?.uploaderIconSize,
      uploaderIconColor: other?.uploaderIconColor,
      uploaderTextColor: other?.uploaderTextColor,
      uploaderTextFontSize: other?.uploaderTextFontSize,
      uploaderUploadInactiveBackgroundColor:
          other?.uploaderUploadInactiveBackgroundColor,
      uploaderUploadActiveBackgroundColor:
          other?.uploaderUploadActiveBackgroundColor,
      uploaderDeleteIconColor: other?.uploaderDeleteIconColor,
      uploaderDeleteIconSize: other?.uploaderDeleteIconSize,
      uploaderDeleteBorderRadius: other?.uploaderDeleteBorderRadius,
      uploaderDeleteBackgroundColor: other?.uploaderDeleteBackgroundColor,
      uploaderMaskTextColor: other?.uploaderMaskTextColor,
      uploaderMaskTextFontSize: other?.uploaderMaskTextFontSize,
      uploaderMaskIconColor: other?.uploaderMaskIconColor,
      uploaderMaskIconSize: other?.uploaderMaskIconSize,
      uploaderMaskBackgroundColor: other?.uploaderMaskBackgroundColor,
      uploaderLoadingIconSize: other?.uploaderLoadingIconSize,
      uploaderLoadingIconColor: other?.uploaderLoadingIconColor,
      uploaderDisabledOpacity: other?.uploaderDisabledOpacity,
    );
  }

  /// 线性插值
  static DSUploaderThemeData lerp(
      DSUploaderThemeData? a, DSUploaderThemeData? b, double t) {
    return DSUploaderThemeData(
      uploaderBackgroundColor:
          Color.lerp(a?.uploaderBackgroundColor, b?.uploaderBackgroundColor, t),
      uploaderBorderRadius: BorderRadius.lerp(
          a?.uploaderBorderRadius, b?.uploaderBorderRadius, t),
      uploaderIconSize: lerpDouble(a?.uploaderIconSize, b?.uploaderIconSize, t),
      uploaderIconColor:
          Color.lerp(a?.uploaderIconColor, b?.uploaderIconColor, t),
      uploaderTextColor:
          Color.lerp(a?.uploaderTextColor, b?.uploaderTextColor, t),
      uploaderTextFontSize:
          lerpDouble(a?.uploaderTextFontSize, b?.uploaderTextFontSize, t),
      uploaderUploadInactiveBackgroundColor: Color.lerp(
          a?.uploaderUploadInactiveBackgroundColor,
          b?.uploaderUploadInactiveBackgroundColor,
          t),
      uploaderUploadActiveBackgroundColor: Color.lerp(
          a?.uploaderUploadActiveBackgroundColor,
          b?.uploaderUploadActiveBackgroundColor,
          t),
      uploaderDeleteIconColor:
          Color.lerp(a?.uploaderDeleteIconColor, b?.uploaderDeleteIconColor, t),
      uploaderDeleteIconSize:
          lerpDouble(a?.uploaderDeleteIconSize, b?.uploaderDeleteIconSize, t),
      uploaderDeleteBorderRadius: BorderRadius.lerp(
          a?.uploaderDeleteBorderRadius, b?.uploaderDeleteBorderRadius, t),
      uploaderDeleteBackgroundColor: Color.lerp(
          a?.uploaderDeleteBackgroundColor,
          b?.uploaderDeleteBackgroundColor,
          t),
      uploaderMaskTextColor:
          Color.lerp(a?.uploaderMaskTextColor, b?.uploaderMaskTextColor, t),
      uploaderMaskTextFontSize: lerpDouble(
          a?.uploaderMaskTextFontSize, b?.uploaderMaskTextFontSize, t),
      uploaderMaskIconColor:
          Color.lerp(a?.uploaderMaskIconColor, b?.uploaderMaskIconColor, t),
      uploaderMaskIconSize:
          lerpDouble(a?.uploaderMaskIconSize, b?.uploaderMaskIconSize, t),
      uploaderMaskBackgroundColor: Color.lerp(
          a?.uploaderMaskBackgroundColor, b?.uploaderMaskBackgroundColor, t),
      uploaderLoadingIconSize:
          lerpDouble(a?.uploaderLoadingIconSize, b?.uploaderLoadingIconSize, t),
      uploaderLoadingIconColor: Color.lerp(
          a?.uploaderLoadingIconColor, b?.uploaderLoadingIconColor, t),
      uploaderDisabledOpacity:
          lerpDouble(a?.uploaderDisabledOpacity, b?.uploaderDisabledOpacity, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      uploaderBackgroundColor,
      uploaderBorderRadius,
      uploaderIconSize,
      uploaderIconColor,
      uploaderTextColor,
      uploaderTextFontSize,
      uploaderUploadInactiveBackgroundColor,
      uploaderUploadActiveBackgroundColor,
      uploaderDeleteIconColor,
      uploaderDeleteIconSize,
      uploaderDeleteBorderRadius,
      uploaderDeleteBackgroundColor,
      uploaderMaskTextColor,
      uploaderMaskTextFontSize,
      uploaderMaskBackgroundColor,
      uploaderMaskIconColor,
      uploaderMaskIconSize,
      uploaderLoadingIconSize,
      uploaderLoadingIconColor,
      uploaderDisabledOpacity,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSUploaderThemeData &&
        other.uploaderBackgroundColor == uploaderBackgroundColor &&
        other.uploaderBorderRadius == uploaderBorderRadius &&
        other.uploaderIconSize == uploaderIconSize &&
        other.uploaderIconColor == uploaderIconColor &&
        other.uploaderTextColor == uploaderTextColor &&
        other.uploaderTextFontSize == uploaderTextFontSize &&
        other.uploaderUploadInactiveBackgroundColor ==
            uploaderUploadInactiveBackgroundColor &&
        other.uploaderUploadActiveBackgroundColor ==
            uploaderUploadActiveBackgroundColor &&
        other.uploaderDeleteIconColor == uploaderDeleteIconColor &&
        other.uploaderDeleteIconSize == uploaderDeleteIconSize &&
        other.uploaderDeleteBorderRadius == uploaderDeleteBorderRadius &&
        other.uploaderDeleteBackgroundColor == uploaderDeleteBackgroundColor &&
        other.uploaderMaskTextColor == uploaderMaskTextColor &&
        other.uploaderMaskTextFontSize == uploaderMaskTextFontSize &&
        other.uploaderMaskBackgroundColor == uploaderMaskBackgroundColor &&
        other.uploaderMaskIconColor == uploaderMaskIconColor &&
        other.uploaderMaskIconSize == uploaderMaskIconSize &&
        other.uploaderLoadingIconSize == uploaderLoadingIconSize &&
        other.uploaderLoadingIconColor == uploaderLoadingIconColor &&
        other.uploaderDisabledOpacity == uploaderDisabledOpacity;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<Color>(
        'padding', uploaderBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<BorderRadius>(
        'padding', uploaderBorderRadius,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('padding', uploaderIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('padding', uploaderIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('padding', uploaderTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('padding', uploaderTextFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'padding', uploaderUploadInactiveBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'padding', uploaderUploadActiveBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'padding', uploaderDeleteIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'padding', uploaderDeleteIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<BorderRadius>(
        'padding', uploaderDeleteBorderRadius,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'padding', uploaderDeleteBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('padding', uploaderMaskTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'padding', uploaderMaskTextFontSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('padding', uploaderMaskIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('padding', uploaderMaskIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'padding', uploaderMaskBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'padding', uploaderLoadingIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'padding', uploaderLoadingIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'padding', uploaderDisabledOpacity,
        defaultValue: null));
  }
}

/// 标签主题
class DSUploaderTheme extends InheritedTheme {
  /// 构造
  const DSUploaderTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSUploaderThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSUploaderTheme.of(context).merge(data);
        return DSUploaderTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题数据
  final DSUploaderThemeData data;

  /// 上下文主题数据
  static DSUploaderThemeData of(BuildContext context) {
    final DSUploaderTheme? uploaderTheme =
        context.dependOnInheritedWidgetOfExactType<DSUploaderTheme>();
    return uploaderTheme?.data ?? DSTheme.of(context).uploaderThemeData;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSUploaderTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSUploaderTheme oldWidget) => data != oldWidget.data;
}
