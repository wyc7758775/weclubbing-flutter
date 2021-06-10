import 'dart:ui';

/// 查询索引抽象类
abstract class PropertyIndexBuilder<T> {
  ///
  const PropertyIndexBuilder();

  /// 查询索引
  T indexProperty(int index);

  /// 通知更改
  void notifyChange(String value) {}
}

/// 颜色查询索引抽象类
abstract class ColorBuilder extends PropertyIndexBuilder<Color> {
  /// 构造
  const ColorBuilder();
}

/// 固定单颜色构建
class FixedColorBuilder extends ColorBuilder {
  /// 颜色
  final Color color;

  /// 构造
  const FixedColorBuilder(this.color);

  @override
  Color indexProperty(int index) => color;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FixedColorBuilder &&
          runtimeType == other.runtimeType &&
          color == other.color;

  @override
  int get hashCode => color.hashCode;
}

/// 自定义单颜色集合构建
class FixedColorListBuilder extends ColorBuilder {
  /// 构造
  const FixedColorListBuilder(this.colorList);

  /// 颜色集合
  final List<Color> colorList;

  @override
  Color indexProperty(int index) => colorList[index];

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FixedColorListBuilder &&
          runtimeType == other.runtimeType &&
          colorList == other.colorList;

  @override
  int get hashCode => colorList.hashCode;
}

/// 输入、输出颜色构建
class ListenColorBuilder extends ColorBuilder {
  /// 构造
  ListenColorBuilder(this.inColor, this.outColor);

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
      other is ListenColorBuilder &&
          runtimeType == other.runtimeType &&
          inColor == other.inColor &&
          outColor == other.outColor &&
          maxIndex == other.maxIndex;

  @override
  int get hashCode => inColor.hashCode ^ outColor.hashCode ^ maxIndex.hashCode;
}
