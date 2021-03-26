import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart' as getx;

import '../design_widgets.dart';

/// 尖角位置
enum BubbleArrowDirection {
  /// 上左
  topCenter,

  /// 上中
  topLeft,

  /// 上右
  topRight,

  /// 下中
  bottomCenter,

  /// 下左
  bottomLeft,

  /// 下右
  bottomRight,

  /// 右上
  rightTop,

  /// 右中
  rightCenter,

  /// 右下
  rightBottom,

  /// 左上
  leftTop,

  /// 左中
  leftCenter,

  /// 左下
  leftBottom,
}

class DSPopOver {
  OverlayState? overlayState;
  OverlayEntry? _overlayEntry;

  bool _showing = false;

  double? left;
  double? top;
  Widget? view;
  List<String>? options;
  bool? useOverlay;
  BubbleArrowDirection? direction;

  BuildContext? mContext;

  static final DSPopOver _singleton = DSPopOver._getInstance();

  ///
  factory DSPopOver() {
    return _singleton;
  }

  DSPopOver._getInstance() {
    final GlobalKey<NavigatorState> key = getx.Get.key!;

    final NavigatorState state = key.currentState!;

    overlayState = state.overlay;
  }

  void show({
    double? left,
    double? top,
    Widget? view,
    List<String>? options,
    bool? useOverlay,
    BubbleArrowDirection? direction
  }) {
    this.left = left;
    this.top = top;
    this.view = view;
    this.options = options;
    this.useOverlay = useOverlay;
    this.direction = direction;

    if (_overlayEntry != null) {
      update();
    } else {
      create();
    }
  }

  Future<Null> dismiss() async {
    if (_overlayEntry != null && overlayState != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
      options = null;
      mContext = null;
      view = null;
    }
  }

  Future<bool> _willPop() async {
    _overlayEntry!.remove();
    _overlayEntry = null;
    return true;
  }

  void update() {
    _overlayEntry!.markNeedsBuild();
  }

  void create() {
    _showing = true;
    _overlayEntry = OverlayEntry(builder: (BuildContext context) {
      mContext = context;

      Widget temp = getContent();

      if (useOverlay ?? true) {
        return Positioned(
            top: top,
            bottom: left,
            child: WillPopScope(
              onWillPop: _willPop,
              child: Material(
                color: Colors.grey,
//                color: Colors.transparent,
                child: DSTouchable(onPress: (){
                  dismiss();
                },child: temp),
              ),
            ));
      } else {
        return Positioned(
            top: top,
            bottom: left,
            child: WillPopScope(
              onWillPop: _willPop,
              child: temp,
            ));
      }
    });

    overlayState!.insert(_overlayEntry!);
  }

  Widget getContent(){
    return Container(
        alignment: Alignment.center,
        child: DSView(
          children: [
            BubbleWidget(
              child: view,
            )
          ],
        ));
  }
}

///
class BubbleWidget extends StatefulWidget {
  /// 尖角位置
  BubbleArrowDirection direction;

  /// 尖角高度
  double arrHeight;

  /// 尖角角度
  double arrAngle;

  /// 圆角半径
  double radius;

  /// 边距
  double length;

  /// 颜色
  Color color;

  /// 边框颜色
  Color borderColor;

  /// 边框宽度
  double strokeWidth;

  /// 填充样式
  PaintingStyle style;

  /// 子 Widget
  Widget? child;

  /// 子 Widget 与起泡间距
  double innerPadding;

  ///
  BubbleWidget({
    Key? key,
    this.color = Colors.white,
    this.direction = BubbleArrowDirection.topLeft,
    this.length = 1,
    this.arrHeight = 12.0,
    this.arrAngle = 60.0,
    this.radius = 10.0,
    this.strokeWidth = 4.0,
    this.style = PaintingStyle.fill,
    this.borderColor = Colors.transparent,
    this.child,
    this.innerPadding = 5.0,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _BubbleWidgetState();
  }
}

class _BubbleWidgetState extends State<BubbleWidget> {
  final GlobalKey _key = GlobalKey();

  double width = 0;
  double height = 0;

  @override
  Widget build(BuildContext context) {
    if (width == 0) {
      Future.delayed(Duration(microseconds: 1000), () {
        final RenderBox renderBox =
            _key.currentContext!.findRenderObject() as RenderBox;

        width = renderBox.paintBounds.width;

        height = renderBox.paintBounds.height;

        setState(() {});
      });
    }

    var child = Container(
        key: _key,child: widget.child);

    double top = (widget.direction == BubbleArrowDirection.topLeft ||
        widget.direction == BubbleArrowDirection.topCenter ||
        widget.direction == BubbleArrowDirection.topRight)
        ? widget.arrHeight + widget.innerPadding
        : widget.innerPadding;

    double left = (widget.direction == BubbleArrowDirection.leftCenter ||
        widget.direction == BubbleArrowDirection.leftBottom ||
        widget.direction == BubbleArrowDirection.leftTop)
        ? widget.arrHeight + widget.innerPadding
        : widget.innerPadding;

    Widget bubbleWidget = Container(
        child: Stack(children: <Widget>[
          if (width > 0)
            Container(
              child: CustomPaint(
                painter: BubbleCanvas(
                    width: width,
                    height: height,
                    radius: widget.radius,
                    direction: widget.direction,
                    arrowSize: widget.arrHeight,
                    padding: widget.innerPadding),
              ),
            ),
          if (width > 0)
            Container(
              child: CustomPaint(
                painter: AngleCanvas(
                    width: width,
                    height: height,
                    direction: widget.direction,
                arrowSize: widget.arrHeight),
              ),
            ),
          Container(
            padding: EdgeInsets.only(
                top: top,
                left: left,),
            child: child,
          ),
        ]));

    return bubbleWidget;
  }
}

class BubbleCanvas extends CustomPainter {
  double width;
  double height;
  double radius;
  double padding;
  Color color;
  Color? stockColor;
  BubbleArrowDirection direction;

  double arrowSize;

  ///
  BubbleCanvas(
      {this.width = 0,
      this.height = 0,
      this.radius = 10,
      this.color = Colors.red,
      this.stockColor,
      this.direction = BubbleArrowDirection.topLeft,
      this.padding = 5,
      this.arrowSize = 20});

  @override
  void paint(Canvas canvas, Size size) {
    final Path path = Path();
    final paint = Paint()
      ..isAntiAlias = true
      ..strokeWidth = 0.0
      ..style = PaintingStyle.fill
      ..color = color
      ..invertColors = false;

    width += padding;
    height += padding;

    double x = 0;
    double y = 0;

    if (direction == BubbleArrowDirection.topLeft ||
        direction == BubbleArrowDirection.topCenter ||
        direction == BubbleArrowDirection.topRight) {
      y += arrowSize;
    } else if (direction == BubbleArrowDirection.bottomLeft ||
        direction == BubbleArrowDirection.bottomRight ||
        direction == BubbleArrowDirection.bottomCenter) {
    } else if (direction == BubbleArrowDirection.leftCenter ||
        direction == BubbleArrowDirection.leftBottom ||
        direction == BubbleArrowDirection.leftTop) {
      x += arrowSize;
    } else if (direction == BubbleArrowDirection.rightCenter ||
        direction == BubbleArrowDirection.rightBottom ||
        direction == BubbleArrowDirection.rightTop) {}

    path.arcTo(
        Rect.fromCircle(center: Offset(x + radius, y + radius), radius: radius),
        pi,
        pi * 0.5,
        false);

    path.moveTo(x + radius, y);

    path.lineTo(x + radius, y);

    path.lineTo(x + width, y);

    path.arcTo(
        Rect.fromCircle(
            center: Offset(x + width + radius, y + radius), radius: radius),
        pi * 1.5,
        pi * 0.5,
        false);

    path.lineTo(x + width + radius * 2, y + radius);

    path.lineTo(x + width + radius * 2, y + height + radius);

    path.arcTo(
        Rect.fromCircle(
            center: Offset(x + width + radius, y + height + radius),
            radius: radius),
        0,
        pi * 0.5,
        false);

    path.lineTo(x + width + radius, y + height + radius * 2);

    path.lineTo(x + width, y + height + radius * 2);

    path.arcTo(
        Rect.fromCircle(
            center: Offset(x + radius, y + height + radius), radius: radius),
        pi * 0.5,
        pi * 0.5,
        false);

    path.lineTo(x + radius, y + height + radius * 2);

    path.lineTo(x, y + height + radius);

    path.lineTo(x, y + radius);

    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class AngleCanvas extends CustomPainter {
  /// 位置
  BubbleArrowDirection direction;

  /// 宽
  double width;

  /// 高
  double height;

  /// 箭头大小
  double arrowSize;

  /// 颜色
  Color color;

  ///
  AngleCanvas(
      {this.direction = BubbleArrowDirection.topLeft,
      this.width = 0,
      this.height = 0,
      this.arrowSize = 20,
      this.color = Colors.red});

  @override
  void paint(Canvas canvas, Size size) {
    Path path = Path();
    var paint = Paint()
      ..isAntiAlias = true
      ..strokeWidth = 0.0
      ..style = PaintingStyle.fill
      ..color = color
      ..invertColors = false;

    Offset? start;
    Offset? top;
    Offset? end;

    if (direction == BubbleArrowDirection.topLeft) {
      start = Offset(arrowSize, arrowSize);
      top = Offset(arrowSize + 0.5 * arrowSize, 0);
      end = Offset(arrowSize * 2, arrowSize);
    } else if (direction == BubbleArrowDirection.topCenter) {
      start = Offset(width / 2 - arrowSize / 2, arrowSize);
      top = Offset(width / 2, 0);
      end = Offset(width / 2 + arrowSize / 2, arrowSize);
    } else if (direction == BubbleArrowDirection.topRight) {
      start = Offset(width - arrowSize, arrowSize);
      top = Offset(width - arrowSize / 2, 0);
      end = Offset(width, arrowSize);
    } else if (direction == BubbleArrowDirection.bottomLeft) {
      start = Offset(arrowSize, height + arrowSize);
      top = Offset(arrowSize + 0.5 * arrowSize, height + arrowSize * 2);
      end = Offset(arrowSize * 2, height + arrowSize);
    } else if (direction == BubbleArrowDirection.bottomCenter) {
      start = Offset(width / 2 - arrowSize / 2, height + arrowSize);
      top = Offset(width / 2, height + arrowSize * 2);
      end = Offset(width / 2 + arrowSize / 2, height + arrowSize);
    } else if (direction == BubbleArrowDirection.bottomRight) {
      start = Offset(width - arrowSize, height + arrowSize);
      top = Offset(width - arrowSize / 2, height + arrowSize * 2);
      end = Offset(width, height + arrowSize);
    } else if (direction == BubbleArrowDirection.leftTop) {
      start = Offset(arrowSize, arrowSize);
      top = Offset(0, arrowSize + 0.5 * arrowSize);
      end = Offset(arrowSize, arrowSize * 2);
    } else if (direction == BubbleArrowDirection.leftCenter) {
      start = Offset(arrowSize, height / 2 - arrowSize / 2);
      top = Offset(0, height / 2);
      end = Offset(arrowSize, height / 2 + arrowSize / 2);
    } else if (direction == BubbleArrowDirection.leftBottom) {
      start = Offset(arrowSize, height - arrowSize);
      top = Offset(0, height - arrowSize / 2);
      end = Offset(arrowSize, height);
    } else if (direction == BubbleArrowDirection.rightTop) {
      start = Offset(width + arrowSize, arrowSize);
      top = Offset(width + arrowSize * 2, arrowSize + 0.5 * arrowSize);
      end = Offset(width + arrowSize, arrowSize * 2);
    } else if (direction == BubbleArrowDirection.rightCenter) {
      start = Offset(width + arrowSize, height / 2 - arrowSize / 2);
      top = Offset(width + arrowSize * 2, height / 2);
      end = Offset(width + arrowSize, height / 2 + arrowSize / 2);
    } else if (direction == BubbleArrowDirection.rightBottom) {
      start = Offset(width + arrowSize, height - arrowSize);
      top = Offset(width + arrowSize * 2, height - 0.5 * arrowSize);
      end = Offset(width + arrowSize, height);
    }

    path.moveTo(start!.dx, start.dy);

    path.lineTo(top!.dx, top.dy);

    path.lineTo(end!.dx, end.dy);

    path.lineTo(start.dx, start.dy);

    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
