part of 'slider.dart';

/// 指示器显示类型
enum DSSliderShowValueIndicator {
  /// 分段时显示，设置了divisions
  onlyForDiscrete,

  /// 连续时显示，divisions不设置
  onlyForContinuous,

  /// 总显示
  always,

  /// 不显示
  never,
}

///
enum DSSliderThumb {
  ///
  start,

  ///
  end,
}

///
typedef DSSliderSemanticFormatterCallback = String Function(double value);

///
typedef DSSliderRangeThumbSelector = DSSliderThumb? Function(
  TextDirection textDirection,
  DSSliderRangeValues values,
  double tapValue,
  Size thumbSize,
  Size trackSize,
  double dx,
);

///
@immutable
class DSSliderRangeValues {
  ///
  const DSSliderRangeValues(this.start, this.end);

  ///
  final double start;

  ///
  final double end;

  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) return false;
    return other is DSSliderRangeValues &&
        other.start == start &&
        other.end == end;
  }

  @override
  int get hashCode => hashValues(start, end);

  @override
  String toString() {
    return '${objectRuntimeType(this, 'RangeValues')}($start, $end)';
  }
}

///
@immutable
class DSSliderRangeLabels {
  ///
  const DSSliderRangeLabels(this.start, this.end);

  ///
  final String start;

  ///
  final String end;

  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) return false;
    return other is DSSliderRangeLabels &&
        other.start == start &&
        other.end == end;
  }

  @override
  int get hashCode => hashValues(start, end);

  @override
  String toString() {
    return '${objectRuntimeType(this, 'RangeLabels')}($start, $end)';
  }
}

///
typedef DSSliderPaintValueIndicator = void Function(
    PaintingContext context, Offset offset);

///
typedef DSSliderPaintRangeValueIndicator = void Function(
    PaintingContext context, Offset offset);
