import 'package:flutter/material.dart';

/// 设计规范-组件规范-图片规范
class DSImageTheme {
  /// 构造
  const DSImageTheme({
    required this.imagePlaceholderBackgroundColor,
    required this.imageLoadingIconSize,
    required this.imageLoadingIconColor,
    required this.imageErrorIconSize,
    required this.imageErrorIconColor,
  });

  /// 占位背景颜色
  final Color imagePlaceholderBackgroundColor;

  /// 加载图片大小
  final double imageLoadingIconSize;

  /// 加载图片颜色
  final Color imageLoadingIconColor;

  /// 出错图片大小
  final double imageErrorIconSize;

  /// 加载图片颜色
  final Color imageErrorIconColor;

  /// 复制
  DSImageTheme copyWith({
    Color? imagePlaceholderTextColor,
    Color? imagePlaceholderBackgroundColor,
    double? imageLoadingIconSize,
    Color? imageLoadingIconColor,
    double? imageErrorIconSize,
    Color? imageErrorIconColor,
  }) {
    return DSImageTheme(
      imagePlaceholderBackgroundColor: imagePlaceholderBackgroundColor ??
          this.imagePlaceholderBackgroundColor,
      imageLoadingIconSize: imageLoadingIconSize ?? this.imageLoadingIconSize,
      imageLoadingIconColor:
          imageLoadingIconColor ?? this.imageLoadingIconColor,
      imageErrorIconSize: imageErrorIconSize ?? this.imageErrorIconSize,
      imageErrorIconColor: imageErrorIconColor ?? this.imageErrorIconColor,
    );
  }

  /// 合并
  DSImageTheme merge(DSImageTheme? other) {
    return copyWith(
      imagePlaceholderBackgroundColor: other?.imagePlaceholderBackgroundColor,
      imageLoadingIconSize: other?.imageLoadingIconSize,
      imageLoadingIconColor: other?.imageLoadingIconColor,
      imageErrorIconSize: other?.imageErrorIconSize,
      imageErrorIconColor: other?.imageErrorIconColor,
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
        "imagePlaceholderBackgroundColor": imagePlaceholderBackgroundColor,
        "imageLoadingIconSize": imageLoadingIconSize,
        "imageLoadingIconColor": imageLoadingIconColor,
        "imageErrorIconSize": imageErrorIconSize,
        "imageErrorIconColor": imageErrorIconColor,
      };
}
