import 'package:flutter/material.dart';

///
class DSTooltipPositionDependentBox {
  ///
  final Offset offset;

  ///
  final AxisDirection axisDirection;

  ///
  const DSTooltipPositionDependentBox({
    required this.offset,
    required this.axisDirection,
  });

  ///
  DSTooltipPositionDependentBox copyWith({
    Offset? offset,
    AxisDirection? axisDirection,
  }) {
    return DSTooltipPositionDependentBox(
      offset: offset ?? this.offset,
      axisDirection: axisDirection ?? this.axisDirection,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is DSTooltipPositionDependentBox &&
        other.offset == offset &&
        other.axisDirection == axisDirection;
  }

  @override
  int get hashCode => offset.hashCode ^ axisDirection.hashCode;

  @override
  String toString() {
    return 'PositionDependentBox(  $offset,  $axisDirection  )';
  }
}
