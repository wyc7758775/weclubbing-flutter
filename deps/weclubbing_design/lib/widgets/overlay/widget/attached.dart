// ignore_for_file: non_constant_identifier_names
part of 'widget.dart';

/// 定位Delegate
/// 使用该类默认是以Offset(0,app导航栏高度)为原点
class DSOverlayPositionDelegate extends SingleChildLayoutDelegate {
  ///
  const DSOverlayPositionDelegate({
    required this.target,
    required this.verticalOffset,
    required this.horizontalOffset,
    this.enableSafeArea = true,
    DSOverlayPreferDirection? preferDirection,
    this.forceDirection = false,
  }) : preferDirection = preferDirection ?? DSOverlayPreferDirection.topCenter;

  ///
  final bool enableSafeArea;

  ///
  final Rect target;

  ///
  final double verticalOffset;

  ///
  final double horizontalOffset;

  ///
  final DSOverlayPreferDirection preferDirection;

  ///
  final bool forceDirection;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final double top =
        enableSafeArea ? MediaQueryData.fromWindow(window).padding.top : 0;
    return DSOverlayPositionBox(
      containerRect: Rect.fromLTWH(0, top, size.width, size.height - top),
      size: childSize,
      targetRect: target,
      verticalOffset: verticalOffset,
      horizontalOffset: horizontalOffset,
      preferDirection: preferDirection,
      forceDirection: forceDirection,
    );
  }

  @override
  bool shouldRelayout(DSOverlayPositionDelegate oldDelegate) {
    return target != oldDelegate.target ||
        verticalOffset != oldDelegate.verticalOffset ||
        preferDirection != oldDelegate.preferDirection ||
        forceDirection != oldDelegate.forceDirection;
  }
}

/// 当该方法推断出来的方向等于xxxCenter时
/// 则verticalOffset或者horizontalOffset失效
/// 例如:
/// 推断出来是topCent方向则horizontalOffset将会没效果,verticalOffset正常使用
Offset DSOverlayPositionBox({
  required Size size,
  required Rect containerRect,
  required Rect targetRect,
  required DSOverlayPreferDirection preferDirection,
  bool forceDirection = false,
  double verticalOffset = 0.0,
  double horizontalOffset = 0.0,
}) {
  assert(verticalOffset >= 0, 'verticalOffset must be a positive number');
  assert(horizontalOffset >= 0, 'horizontalOffset must be a positive number');
  // 裁剪
  if (containerRect.overlaps(targetRect)) {
    targetRect = targetRect.intersect(containerRect);
  } else {
    // ignore: parameter_assignments
    targetRect = Rect.fromLTWH(containerRect.left, containerRect.top, 0, 0);
  }

  bool canPlaceTop({double extraSpace = 0}) {
    return size.height + verticalOffset <
        targetRect.top - containerRect.top + extraSpace;
  }

  bool canPlaceBottom({double extraSpace = 0}) {
    return size.height + verticalOffset <
        containerRect.bottom - targetRect.bottom + extraSpace;
  }

  bool canPlaceLeft({double extraSpace = 0}) {
    return size.width + horizontalOffset <
        targetRect.left - containerRect.left + extraSpace;
  }

  bool canPlaceRight({double extraSpace = 0}) {
    return size.width + horizontalOffset <
        containerRect.right - targetRect.right + extraSpace;
  }

  String direction;

  if (!forceDirection) {
    // 判断主方向，index由小到大
    if (preferDirection.toString().contains('.top')) {
      direction = canPlaceTop() ? "top" : "bottom";
    } else if (preferDirection.toString().contains('.bottom')) {
      direction = canPlaceBottom() ? "bottom" : "top";
    } else if (preferDirection.toString().contains('.left')) {
      direction = canPlaceLeft() ? "left" : "right";
    } else {
      direction = canPlaceRight() ? "right" : "left";
    }

    // 判断对齐方向
    String _direction = preferDirection.toString().split('.').last;
    if (preferDirection.toString().contains('.top') ||
        preferDirection.toString().contains('.bottom')) {
      _direction = _direction.replaceAll("top", "").replaceAll("bottom", "");

      switch (_direction) {
        case "Left":
          direction += canPlaceRight(extraSpace: targetRect.width)
              ? "Left"
              : canPlaceLeft(extraSpace: targetRect.width)
                  ? "Right"
                  : "Center";
          break;
        case "Center":
          direction += "Center";
          break;
        case "Right":
          direction += canPlaceLeft(extraSpace: targetRect.width)
              ? "Right"
              : canPlaceRight(extraSpace: targetRect.width)
                  ? "Left"
                  : "Center";
          break;
      }
    } else {
      _direction = _direction.replaceAll("left", "").replaceAll("right", "");
      switch (_direction) {
        case "Top":
          direction += canPlaceBottom(extraSpace: targetRect.height)
              ? "Top"
              : canPlaceTop(extraSpace: targetRect.height)
                  ? "Bottom"
                  : "Center";
          break;
        case "Center":
          direction += "Center";
          break;
        case "Bottom":
          direction += canPlaceTop(extraSpace: targetRect.height)
              ? "Bottom"
              : canPlaceBottom(extraSpace: targetRect.height)
                  ? "Top"
                  : "Center";
          break;
      }
    }
  } else {
    direction = preferDirection.toString().split('.').last;
  }

  /// 计算偏移
  Offset resultOffset = Offset.zero;
  switch (direction) {
    case "topLeft":
      resultOffset = targetRect.topLeft -
          Offset(0, size.height) +
          Offset(
            horizontalOffset,
            -verticalOffset,
          );
      break;
    case "topCenter":
      final bool rightOverflow =
          size.width / 2 > containerRect.right - targetRect.topCenter.dx;
      final bool leftOverflow =
          size.width / 2 > targetRect.topCenter.dx - containerRect.left;
      if (rightOverflow && !leftOverflow) {
        resultOffset = Offset(
            containerRect.right - size.width, targetRect.top - size.height);
      } else if (leftOverflow && !rightOverflow) {
        resultOffset = Offset(containerRect.left, targetRect.top - size.height);
      } else {
        resultOffset =
            targetRect.topCenter - Offset(size.width / 2, size.height);
      }
      resultOffset += Offset(0, -verticalOffset);
      break;
    case "topRight":
      resultOffset = targetRect.topRight -
          Offset(size.width, size.height) +
          Offset(
            -horizontalOffset,
            -verticalOffset,
          );
      break;
    case "bottomLeft":
      resultOffset =
          targetRect.bottomLeft + Offset(horizontalOffset, verticalOffset);
      break;
    case "bottomCenter":
      final bool rightOverflow =
          size.width / 2 > containerRect.right - targetRect.topCenter.dx;
      final bool leftOverflow =
          size.width / 2 > targetRect.topCenter.dx - containerRect.left;
      if (rightOverflow && !leftOverflow) {
        resultOffset =
            Offset(containerRect.right - size.width, targetRect.bottom);
      } else if (leftOverflow && !rightOverflow) {
        resultOffset = Offset(containerRect.left, targetRect.bottom);
      } else {
        resultOffset = targetRect.bottomCenter - Offset(size.width / 2, 0);
      }
      resultOffset += Offset(0, verticalOffset);
      break;
    case "bottomRight":
      resultOffset = targetRect.bottomRight -
          Offset(size.width, 0) +
          Offset(-horizontalOffset, verticalOffset);
      break;
    case "leftTop":
      resultOffset = targetRect.topLeft -
          Offset(size.width, 0) +
          Offset(-horizontalOffset, verticalOffset);
      break;
    case "leftCenter":
      final bool topOverflow =
          size.height / 2 > targetRect.centerLeft.dy - containerRect.top;
      final bool bottomOverflow =
          size.height / 2 > containerRect.bottom - targetRect.centerLeft.dy;
      if (topOverflow && !bottomOverflow) {
        resultOffset = Offset(
          targetRect.left - size.width,
          containerRect.top,
        );
      } else if (bottomOverflow && !topOverflow) {
        resultOffset = Offset(
          targetRect.left - size.width,
          containerRect.bottom - size.height,
        );
      } else {
        resultOffset =
            targetRect.centerLeft - Offset(size.width, size.height / 2);
      }
      resultOffset += Offset(-horizontalOffset, 0);
      break;
    case "leftBottom":
      resultOffset = targetRect.bottomLeft -
          Offset(size.width, size.height) +
          Offset(-horizontalOffset, -verticalOffset);
      break;
    case "rightTop":
      resultOffset =
          targetRect.topRight + Offset(horizontalOffset, verticalOffset);
      break;
    case "rightCenter":
      final bool topOverflow =
          size.height / 2 > targetRect.centerLeft.dy - containerRect.top;
      final bool bottomOverflow =
          size.height / 2 > containerRect.bottom - targetRect.centerLeft.dy;
      if (topOverflow && !bottomOverflow) {
        resultOffset = Offset(
          targetRect.right,
          containerRect.top,
        );
      } else if (bottomOverflow && !topOverflow) {
        resultOffset = Offset(
          targetRect.right,
          containerRect.bottom - size.height,
        );
      } else {
        resultOffset = targetRect.centerRight - Offset(0, size.height / 2);
      }
      resultOffset += Offset(horizontalOffset, 0);
      break;
    case "rightBottom":
      resultOffset = targetRect.bottomRight -
          Offset(0, size.height) +
          Offset(horizontalOffset, -verticalOffset);
      break;
  }
  return resultOffset;
}
