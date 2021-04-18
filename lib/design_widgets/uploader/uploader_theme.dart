import 'package:flutter/material.dart';

/// 设计规范-组件规范-文件上传规范
class DSUploaderTheme {
  /// 构造
  DSUploaderTheme({
    required this.uploaderBackgroundColor,
    required this.uploaderSize,
    required this.uploaderIconSize,
    required this.uploaderIconColor,
    required this.uploaderTextColor,
    required this.uploaderTextFontSize,
    required this.uploaderUploadInactiveBackgroundColor,
    required this.uploaderUploadActiveBackgroundColor,
    required this.uploaderDeleteIconColor,
    required this.uploaderDeleteIconSize,
    required this.uploaderDeleteBackgroundColor,
    required this.uploaderMaskTextColor,
    required this.uploaderMaskTextFontSize,
    required this.uploaderMaskIconColor,
    required this.uploaderMaskIconSize,
    required this.uploaderMaskBackgroundColor,
    required this.uploaderLoadingIconSize,
    required this.uploaderLoadingIconColor,
    required this.uploaderDisabledOpacity,
  });

  /// 上传项大小
  final Color uploaderBackgroundColor;

  /// 上传项大小
  final double uploaderSize;

  /// 上传图标大小
  final double uploaderIconSize;

  /// 上传图标颜色
  final Color uploaderIconColor;

  /// 上传文字颜色
  final Color uploaderTextColor;

  /// 上传文字大小
  final double uploaderTextFontSize;

  /// 上传区域背景颜色
  final Color uploaderUploadInactiveBackgroundColor;

  /// 上传点击背景颜色
  final Color uploaderUploadActiveBackgroundColor;

  /// 删除按钮背景颜色
  final Color uploaderDeleteIconColor;

  /// 删除按钮颜色
  final double uploaderDeleteIconSize;

  /// 删除按钮背景颜色
  final Color uploaderDeleteBackgroundColor;

  /// 上传遮罩文字颜色
  final Color uploaderMaskTextColor;

  /// 上传遮罩文字大小
  final double uploaderMaskTextFontSize;

  /// 上传遮罩图标颜色
  final Color uploaderMaskIconColor;

  /// 上传遮罩图标大小
  final double uploaderMaskIconSize;

  /// 上传遮罩背景颜色
  final Color uploaderMaskBackgroundColor;

  /// 上传图标大小
  final double uploaderLoadingIconSize;

  /// 上传图标颜色
  final Color uploaderLoadingIconColor;

  /// 禁用上传透明度
  final double uploaderDisabledOpacity;

  /// 复制
  DSUploaderTheme copyWith({
    Color? uploaderBackgroundColor,
    double? uploaderSize,
    double? uploaderIconSize,
    Color? uploaderIconColor,
    Color? uploaderTextColor,
    double? uploaderTextFontSize,
    Color? uploaderUploadInactiveBackgroundColor,
    Color? uploaderUploadActiveBackgroundColor,
    Color? uploaderDeleteIconColor,
    double? uploaderDeleteIconSize,
    Color? uploaderDeleteBackgroundColor,
    Color? uploaderMaskTextColor,
    double? uploaderMaskTextFontSize,
    Color? uploaderMaskBackgroundColor,
    Color? uploaderMaskIconColor,
    double? uploaderMaskIconSize,
    double? uploaderMaskMessageFontSize,
    double? uploaderLoadingIconSize,
    Color? uploaderLoadingIconColor,
    double? uploaderDisabledOpacity,
  }) {
    return DSUploaderTheme(
      uploaderBackgroundColor:
          uploaderBackgroundColor ?? this.uploaderBackgroundColor,
      uploaderSize: uploaderSize ?? this.uploaderSize,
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
  DSUploaderTheme merge(DSUploaderTheme? other) {
    return copyWith(
      uploaderBackgroundColor: other?.uploaderBackgroundColor,
      uploaderSize: other?.uploaderSize,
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
        "uploaderBackgroundColor": uploaderBackgroundColor,
        "uploaderSize": uploaderSize,
        "uploaderIconSize": uploaderIconSize,
        "uploaderIconColor": uploaderIconColor,
        "uploaderTextColor": uploaderTextColor,
        "uploaderTextFontSize": uploaderTextFontSize,
        "uploaderUploadInactiveBackgroundColor":
            uploaderUploadInactiveBackgroundColor,
        "uploaderUploadActiveBackgroundColor":
            uploaderUploadActiveBackgroundColor,
        "uploaderDeleteIconColor": uploaderDeleteIconColor,
        "uploaderDeleteIconSize": uploaderDeleteIconSize,
        "uploaderDeleteBackgroundColor": uploaderDeleteBackgroundColor,
        "uploaderMaskTextColor": uploaderMaskTextColor,
        "uploaderMaskTextFontSize": uploaderMaskTextFontSize,
        "uploaderMaskIconColor": uploaderMaskIconColor,
        "uploaderMaskIconSize": uploaderMaskIconSize,
        "uploaderMaskBackgroundColor": uploaderMaskBackgroundColor,
        "uploaderLoadingIconSize": uploaderLoadingIconSize,
        "uploaderLoadingIconColor": uploaderLoadingIconColor,
        "uploaderDisabledOpacity": uploaderDisabledOpacity,
      };
}
