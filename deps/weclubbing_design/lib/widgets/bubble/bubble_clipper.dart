part of 'bubble.dart';

/// 裁剪器
class BubbleClipper extends CustomClipper<Path> {
  /// 构造
  BubbleClipper({
    required this.radius,
    required this.arrow,
    required this.arrowWidth,
    required this.arrowHeight,
    required this.arrowOffset,
    required this.arrowRadius,
    required this.padding,
  })  : assert(arrowWidth > 0),
        assert(arrowHeight > 0),
        assert(arrowRadius >= 0),
        assert(arrowRadius <= arrowWidth / 2 && arrowRadius <= arrowHeight / 2),
        super() {
    if (arrow == DSBubbleArrow.none) {
      return;
    }
    final arrowString = arrow.toString();
    isCenter = arrowString.contains('Center');
    isVertical =
        arrowString.contains('.top') || arrowString.contains('.bottom');
    // print(
    //     'arrowString:$arrowString, isCenter:$isCenter, isVertical:$isVertical');
    a = isVertical ? arrowWidth : arrowHeight;
    a = isCenter ? a / 2 : a;
    b = !isVertical ? arrowWidth : arrowHeight;
    c = sqrt(a * a + b * b);
    r = isCenter ? arrowRadius / 2 : arrowRadius;
    i = r * c / a;
    j = (i + r) * a / b;
    p = b * r / c;
    k = r * a / c;
    // print('a:$a, b:$b, c:$c, r:$r, i:$i, j:$j, p:$p, k:$k');
    return;
  }

  /// 圆角
  final double radius;

  /// 箭头
  final DSBubbleArrow arrow;

  /// 箭头宽度
  final double arrowWidth;

  /// 箭头高度
  final double arrowHeight;

  /// 箭头偏移
  final double arrowOffset;

  /// 箭头圆角
  final double arrowRadius;

  /// 内边距
  final EdgeInsets padding;

  /// 是否中间
  bool isCenter = false;

  /// 是否纵向
  bool isVertical = false;

  /// 底边
  double a = 0;

  /// 侧边
  double b = 0;

  /// 对边
  double c = 0;

  /// 半径
  double r = 0;

  /// 平行 a 穿过圆心的边，圆心到c的长度
  double i = 0;

  /// 圆心 (x = j, y = r)
  double j = 0;

  /// c 与圆心切点 (x = j - p, y = k + r)
  double p = 0;

  /// c 与圆心切点 (x = j - p, y = k + r)
  double k = 0;

  /// 坐标
  Offset _arrowStartPoint = Offset.zero;

  /// 坐标
  Offset _arrowEndPoint = Offset.zero;

  /// 内边距
  EdgeInsets get edgeInsets {
    // return EdgeInsets.zero;
    switch (arrow) {
      case DSBubbleArrow.leftTop:
      case DSBubbleArrow.leftBottom:
      case DSBubbleArrow.leftCenter:
        return EdgeInsets.only(
          left: b + padding.left,
          top: padding.top,
          right: b + padding.right,
          bottom: padding.bottom,
        );
      case DSBubbleArrow.rightTop:
      case DSBubbleArrow.rightBottom:
      case DSBubbleArrow.rightCenter:
        return EdgeInsets.only(
          left: padding.left,
          top: padding.top,
          right: b + padding.right,
          bottom: padding.bottom,
        );
      case DSBubbleArrow.topLeft:
      case DSBubbleArrow.topCenter:
      case DSBubbleArrow.topRight:
        return EdgeInsets.only(
          left: padding.left,
          top: b + padding.top,
          right: padding.right,
          bottom: padding.bottom,
        );
      case DSBubbleArrow.bottomLeft:
      case DSBubbleArrow.bottomCenter:
      case DSBubbleArrow.bottomRight:
        return EdgeInsets.only(
          left: padding.left,
          top: padding.top,
          right: padding.right,
          bottom: padding.bottom,
        );
      default:
        return EdgeInsets.only(
          left: padding.left,
          top: padding.top,
          right: padding.right,
          bottom: padding.bottom,
        );
    }
  }

  @override
  Path getClip(Size size) {
    final _radius = Radius.circular(radius);
    final path = Path();

    // 矩形
    switch (arrow) {
      case DSBubbleArrow.leftTop:
      case DSBubbleArrow.leftBottom:
      case DSBubbleArrow.leftCenter:
        path.addRRect(
            RRect.fromLTRBR(b, 0, size.width - b, size.height, _radius));
        break;
      case DSBubbleArrow.rightTop:
      case DSBubbleArrow.rightBottom:
      case DSBubbleArrow.rightCenter:
        path.addRRect(
            RRect.fromLTRBR(0, 0, size.width - b, size.height, _radius));
        break;
      case DSBubbleArrow.topLeft:
      case DSBubbleArrow.topCenter:
      case DSBubbleArrow.topRight:
        path.addRRect(RRect.fromLTRBR(0, b, size.width, size.height, _radius));
        break;
      case DSBubbleArrow.bottomLeft:
      case DSBubbleArrow.bottomCenter:
      case DSBubbleArrow.bottomRight:
        path.addRRect(RRect.fromLTRBR(0, 0, size.width, size.height, _radius));
        break;
      default:
        path.addRRect(RRect.fromLTRBR(0, 0, size.width, size.height, _radius));
    }

    // 坐标连线集合
    final List<Offset> _arrowLinePoints = [];
    // 坐标
    double x = 0.0;
    double y = 0.0;

    // 箭头
    switch (arrow) {

      ///
      case DSBubbleArrow.leftTop:
        _arrowStartPoint = Offset(j, arrowOffset);
        _arrowLinePoints.addAll([
          Offset(b + radius, arrowOffset),
          Offset(b + radius, a + arrowOffset),
          Offset(b, a + arrowOffset),
        ]);
        _arrowEndPoint = Offset(j - p, k + r + arrowOffset);
        break;
      case DSBubbleArrow.leftCenter:
        y = size.height / 2;
        _arrowStartPoint = Offset(j - p, y - k - r + arrowOffset);
        _arrowLinePoints.addAll([
          Offset(b, y - a + arrowOffset),
          Offset(b + radius, y - a + arrowOffset),
          Offset(b + radius, y + a + arrowOffset),
          Offset(b, y + a + arrowOffset),
        ]);
        _arrowEndPoint = Offset(j - p, y + k + r + arrowOffset);
        break;
      case DSBubbleArrow.leftBottom:
        y = size.height;
        _arrowStartPoint = Offset(j - p, y - k - r + arrowOffset);
        _arrowLinePoints.addAll([
          Offset(b, y - a + arrowOffset),
          Offset(b + radius, y - a + arrowOffset),
          Offset(b + radius, y + arrowOffset),
        ]);
        _arrowEndPoint = Offset(j - p, y + arrowOffset);
        break;

      ///
      case DSBubbleArrow.rightTop:
        x = size.width;
        _arrowStartPoint = Offset(x - j + p, k + r + arrowOffset);
        _arrowLinePoints.addAll([
          Offset(x - b, a + arrowOffset),
          Offset(x - b - radius, a + arrowOffset),
          Offset(x - b - radius, arrowOffset),
        ]);
        _arrowEndPoint = Offset(x - j, arrowOffset);
        break;
      case DSBubbleArrow.rightCenter:
        x = size.width;
        y = size.height / 2;
        _arrowStartPoint = Offset(x - j + p, y + k + r + arrowOffset);
        _arrowLinePoints.addAll([
          Offset(x - b, y + a + arrowOffset),
          Offset(x - b - radius, y + a + arrowOffset),
          Offset(x - b - radius, y - a + arrowOffset),
          Offset(x - b, y - a + arrowOffset),
        ]);
        _arrowEndPoint = Offset(x - j + p, y - k - r + arrowOffset);
        break;
      case DSBubbleArrow.rightBottom:
        x = size.width;
        y = size.height;
        _arrowStartPoint = Offset(x - j, y + arrowOffset);
        _arrowLinePoints.addAll([
          Offset(x - b - radius, y + arrowOffset),
          Offset(x - b - radius, y - a + arrowOffset),
          Offset(x - b, y - a + arrowOffset),
        ]);
        _arrowEndPoint = Offset(x - j + p, y - k - r + arrowOffset);
        break;

      ///
      case DSBubbleArrow.topLeft:
        _arrowStartPoint = Offset(k + r + arrowOffset, j - p);
        _arrowLinePoints.addAll([
          Offset(a + arrowOffset, b),
          Offset(a + arrowOffset, b + radius),
          Offset(arrowOffset, b + radius),
        ]);
        _arrowEndPoint = Offset(arrowOffset, j);
        break;
      case DSBubbleArrow.topCenter:
        x = size.width / 2;
        _arrowStartPoint = Offset(x + k + r + arrowOffset, j - p);
        _arrowLinePoints.addAll([
          Offset(x + a + arrowOffset, b),
          Offset(x + a + arrowOffset, b + radius),
          Offset(x - a + arrowOffset, b + radius),
          Offset(x - a + arrowOffset, b),
        ]);
        _arrowEndPoint = Offset(x - k - r + arrowOffset, j - p);
        break;
      case DSBubbleArrow.topRight:
        x = size.width;
        _arrowStartPoint = Offset(x + arrowOffset, j);
        _arrowLinePoints.addAll([
          Offset(x + arrowOffset, b + radius),
          Offset(x - a + arrowOffset, b + radius),
          Offset(x - a + arrowOffset, b),
        ]);
        _arrowEndPoint = Offset(x - k - r + arrowOffset, j - p);
        break;

      ///
      case DSBubbleArrow.bottomLeft:
        y = size.height;
        _arrowStartPoint = Offset(arrowOffset, y + b - j);
        _arrowLinePoints.addAll([
          Offset(arrowOffset, y - radius),
          Offset(a + arrowOffset, y - radius),
          Offset(a + arrowOffset, y),
        ]);
        _arrowEndPoint = Offset(k + r + arrowOffset, y + b - j + p);
        break;
      case DSBubbleArrow.bottomCenter:
        x = size.width / 2;
        y = size.height;
        _arrowStartPoint = Offset(x - k - r + arrowOffset, y + b - j + p);
        _arrowLinePoints.addAll([
          Offset(x - a + arrowOffset, y),
          Offset(x - a + arrowOffset, y - radius),
          Offset(x + a + arrowOffset, y - radius),
          Offset(x + a + arrowOffset, y),
        ]);
        _arrowEndPoint = Offset(x + k + r + arrowOffset, y + b - j + p);
        break;
      case DSBubbleArrow.bottomRight:
        x = size.width;
        y = size.height;
        _arrowStartPoint = Offset(x - k - r + arrowOffset, y + b - j + p);
        _arrowLinePoints.addAll([
          Offset(x - a + arrowOffset, y),
          Offset(x - a + arrowOffset, y - radius),
          Offset(x + arrowOffset, y - radius),
        ]);
        _arrowEndPoint = Offset(x + arrowOffset, y + b - j + p);
        break;
      default:
        break;
    }
    // print(
    //     '_arrowStartPoint:$_arrowStartPoint, _arrowLinePoints:$_arrowLinePoints, _arrowEndPoint:$_arrowEndPoint');
    final path2 = Path();
    path2.moveTo(_arrowStartPoint.dx, _arrowStartPoint.dy);
    for (final p in _arrowLinePoints) {
      path2.lineTo(p.dx, p.dy);
    }
    path2.lineTo(_arrowEndPoint.dx, _arrowEndPoint.dy);
    if (arrowRadius != 0) {
      path2.arcToPoint(_arrowStartPoint, radius: Radius.circular(arrowRadius));
    } else {
      path2.lineTo(_arrowStartPoint.dx, _arrowStartPoint.dy);
    }
    path2.close();
    return Path.combine(PathOperation.union, path, path2);
  }

  @override
  bool shouldReclip(BubbleClipper oldClipper) =>
      oldClipper.radius != radius ||
      oldClipper.arrow != arrow ||
      oldClipper.arrowWidth != arrowWidth ||
      oldClipper.arrowHeight != arrowHeight ||
      oldClipper.arrowOffset != arrowOffset ||
      oldClipper.arrowRadius != arrowRadius ||
      oldClipper.padding != padding;
}
