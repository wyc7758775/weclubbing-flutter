part of 'image.dart';

/// 图片样式
class DSImageStyles extends ExtendTheme<DSImageTheme> {
  /// 构造
  const DSImageStyles({
    this.theme,
    this.width,
    this.height,
    this.radius,
    this.round = false,
  });

  /// 自定义主题
  final DSImageTheme? theme;

  /// 宽度
  final double? width;

  /// 高度
  final double? height;

  /// 圆角
  final double? radius;

  /// 是否圆形
  final bool round;

  /// 当前组件主题(Null safety)
  DSImageTheme get activeTheme => componentTheme!.merge(theme);
}
