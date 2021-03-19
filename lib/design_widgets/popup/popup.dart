import 'package:flutter/material.dart';
import 'package:get/get.dart' as getx;
import 'package:weclubbing/design_widgets/design_widgets.dart';

///toast对齐方式
enum DSPopupPosition {
  ///上
  top,

  ///下
  bottom,

  ///左
  left,

  ///右
  right,
}

class DSPopup {
  static void show({
    DSPopupPosition position = DSPopupPosition.bottom,
    DSPopupPosition iconPosition = DSPopupPosition.right,
    bool showIcon = false,
    required Widget child,
  }) {
    if (iconPosition == DSPopupPosition.top ||
        iconPosition == DSPopupPosition.bottom) {
      iconPosition = DSPopupPosition.right;
    }
    Navigator.push<dynamic>(
        getx.Get.context!,
        PopRoute<dynamic>(
            child: DSPopupView(
                position: position,
                showIcon: showIcon,
                iconPosition: iconPosition,
                child: child)));
  }

  static void dismiss() {}
}

///popup弹出层
class DSPopupView extends StatefulWidget {
  ///popup构造
  const DSPopupView(
      {required this.position,
      required this.child,
      required this.showIcon,
      required this.iconPosition});

  ///位置
  final DSPopupPosition position;

  ///子组件
  final Widget child;

  ///是否显示图标
  final bool showIcon;

  ///图标位置
  final DSPopupPosition iconPosition;

  @override
  State<StatefulWidget> createState() {
    return _DSPopupViewState();
  }
}

class _DSPopupViewState extends State<DSPopupView>
    with SingleTickerProviderStateMixin {
  AnimationController? controller;
  Animation<double>? animation;
  Animation<double>? curve;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    controller = AnimationController(
        duration: const Duration(milliseconds: 500), vsync: this);

    curve = CurvedAnimation(parent: controller!, curve: Curves.easeOutBack);

    animation = Tween(begin: 0.0, end: 1.0).animate(curve!)
      ..addListener(() {
        setState(() {
        });
      });

    controller!.forward();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> childer = [];

    final Widget child1 = Expanded(
        child: GestureDetector(
      onTap: () {
        Navigator.of(context).pop();
      },
      child: Container(
        color: Color(0x90000000),
      ),
    ));

    final Widget child2 = Container();

    if (widget.position == DSPopupPosition.left ||
        widget.position == DSPopupPosition.top) {
      childer.add(child2);
      childer.add(child1);
    } else {
      childer.add(child1);
      childer.add(child2);
    }

    Matrix4 matrix4 = Matrix4.translationValues(
      widget.position == DSPopupPosition.left ? (animation!.value - 1) * 100 :
      widget.position == DSPopupPosition.right ? (1 - animation!.value) * 100 : 0,
      widget.position == DSPopupPosition.top ? (animation!.value - 1) * 100 :
      widget.position == DSPopupPosition.bottom ? (1 - animation!.value) * 100 : 0,
      0,
    );

    return Container(
      margin: EdgeInsets.only(top: 300),
      color: Colors.red,
      child: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Material(
          color: Color(0x90000000),
          child: DSView(
            styles: DSViewStyles(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height - 300,
              display: DSViewStylesDisplay.flex,
              flexDirection: (widget.position == DSPopupPosition.left ||
                      widget.position == DSPopupPosition.right)
                  ? DSViewStylesFlexDirection.row
                  : DSViewStylesFlexDirection.column,
              justifyContent: (widget.position == DSPopupPosition.left ||
                      widget.position == DSPopupPosition.top)
                  ? DSViewStylesJustifyContent.flexStart
                  : DSViewStylesJustifyContent.flexEnd,
            ),
            children: [
              AnimatedBuilder(
                  animation: controller!,
                  builder: (context, child) {
                    return Transform(
                      transform: matrix4,
                      alignment: Alignment.center,
                      child: child,
                    );
                  },child: DSView(
                styles: DSViewStyles(
                    height: (widget.position == DSPopupPosition.left ||
                        widget.position == DSPopupPosition.right)
                        ? MediaQuery.of(context).size.height
                        : null,
                    width: (widget.position == DSPopupPosition.top ||
                        widget.position == DSPopupPosition.bottom)
                        ? MediaQuery.of(context).size.width
                        : null,
                    backgroundColor: Colors.white),
                children: [
                  if (widget.showIcon)
                    DSView(
                      styles: DSViewStyles(
                          height: 45,
                          display: DSViewStylesDisplay.flex,
                          flexDirection:
                          DSViewStylesFlexDirection.rowReverse,
                          justifyContent:
                          DSViewStylesJustifyContent.flexEnd,
                          alignItems: DSViewStylesAlignItems.center,
                          backgroundColor: Colors.white),
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: DSIcon(
                            DSIcons.close,
                            size: 30,
                            styles: DSViewStyles(
                                marginRight: 10,
                                display: DSViewStylesDisplay.flex,
                                justifyContent:
                                DSViewStylesJustifyContent.center),
                          ),
                        )
                      ],
                    ),
                  widget.child
                ],
              ),)
            ],
          ),
        ),
      ),
    );
  }
}

///popup
class PopRoute<T> extends PopupRoute<T> {
  final Duration _duration = Duration(milliseconds: 300);
  Widget? child;

  ///构造
  PopRoute({required this.child});

  @override
  // TODO: implement barrierColor
  Color? get barrierColor => null;

  @override
  // TODO: implement barrierDismissible
  bool get barrierDismissible => true;

  @override
  // TODO: implement barrierLabel
  String? get barrierLabel => null;

  @override
  Widget buildPage(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation) {
    return child!;
  }

  @override
  // TODO: implement transitionDuration
  Duration get transitionDuration => _duration;
}
