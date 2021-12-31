import 'dart:ui';

/// 查询索引抽象类
abstract class DSPasswordInputPropertyIndexBuilder<T> {
  ///
  const DSPasswordInputPropertyIndexBuilder();

  /// 查询索引
  T indexProperty(int index);

  /// 通知更改
  void notifyChange(String value) {}
}

/// 颜色查询索引抽象类
abstract class DSPasswordInputColorBuilder
    extends DSPasswordInputPropertyIndexBuilder<Color> {
  /// 构造
  const DSPasswordInputColorBuilder();
}

/// 固定单颜色构建
class DSPasswordInputFixedColorBuilder extends DSPasswordInputColorBuilder {
  /// 颜色
  final Color color;

  /// 构造
  const DSPasswordInputFixedColorBuilder(this.color);

  @override
  Color indexProperty(int index) => color;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DSPasswordInputFixedColorBuilder &&
          runtimeType == other.runtimeType &&
          color == other.color;

  @override
  int get hashCode => color.hashCode;
}

/// 自定义单颜色集合构建
class DSPasswordInputFixedColorsBuilder extends DSPasswordInputColorBuilder {
  /// 构造
  const DSPasswordInputFixedColorsBuilder(this.colors);

  /// 颜色集合
  final List<Color> colors;

  @override
  Color indexProperty(int index) => colors[index];

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DSPasswordInputFixedColorsBuilder &&
          runtimeType == other.runtimeType &&
          colors == other.colors;

  @override
  int get hashCode => colors.hashCode;
}

/// 输入、输出颜色构建
class DSPasswordInputListenColorBuilder extends DSPasswordInputColorBuilder {
  /// 构造
  DSPasswordInputListenColorBuilder(this.inColor, this.outColor);

  /// 输入颜色
  final Color inColor;

  /// 输出颜色
  final Color outColor;

  /// 最大索引
  int maxIndex = 0;

  @override
  Color indexProperty(int index) {
    return index >= maxIndex ? outColor : inColor;
  }

  @override
  void notifyChange(String value) {
    maxIndex = value.length;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DSPasswordInputListenColorBuilder &&
          runtimeType == other.runtimeType &&
          inColor == other.inColor &&
          outColor == other.outColor &&
          maxIndex == other.maxIndex;

  @override
  int get hashCode => inColor.hashCode ^ outColor.hashCode ^ maxIndex.hashCode;
}
