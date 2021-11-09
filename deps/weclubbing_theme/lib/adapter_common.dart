part of 'weclubbing_theme.dart';

@immutable

/// 设计稿规范类
class WBDesign with Diagnosticable {
  /// 构造
  const WBDesign({
    this.width = 375.0,
    this.height = 812.0,
    this.devicePixelRatio = 3.0,
  });

  /// 设计稿宽度(pt/dp)
  final double width;

  /// 设计稿高度(pt/dp)
  final double height;

  /// 设计稿像素密度
  final double devicePixelRatio;

  /// 拷贝
  WBDesign copyWith(
    double? width,
    double? height,
    double? devicePixelRatio,
  ) {
    return WBDesign(
      width: width ?? this.width,
      height: height ?? this.height,
      devicePixelRatio: devicePixelRatio ?? this.devicePixelRatio,
    );
  }

  /// 拷贝
  WBDesign merge(WBDesign? other) {
    return copyWith(
      other?.width,
      other?.height,
      other?.devicePixelRatio,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is WBDesign && other.width == width && other.height == height;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      width,
      height,
      devicePixelRatio,
    ];
    return hashList(values);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    const defaultTheme = WBDesign();
    properties
        .add(DoubleProperty('width', width, defaultValue: defaultTheme.width));
    properties.add(
        DoubleProperty('height', height, defaultValue: defaultTheme.height));
    properties.add(DoubleProperty('devicePixelRatio', devicePixelRatio,
        defaultValue: defaultTheme.devicePixelRatio));
  }
}
