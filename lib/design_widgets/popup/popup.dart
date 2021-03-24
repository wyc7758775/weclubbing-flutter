import 'package:flutter/material.dart';
import 'package:get/get.dart' as getx;
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/icon/icon_data.dart';

import 'popup_styles.dart';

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

  ///居中
  center,
}

enum DSPopupIconPosition {
  topLeft,
  topRight,
  bottomLeft,
  bottomRight,
  topCenter,
  leftCenter,
  rightCenter,
  bottomCenter
}

class DSPopup {
  static void show({
    DSPopupPosition position = DSPopupPosition.center,
    DSPopupIconPosition iconPosition = DSPopupIconPosition.topRight,
    bool showIcon = false,
    DSPopupStyles? styles,
    IconData iconData = DSIcons.close,
    Function? open,
    Function? close,
    Function? overlayClick,
    Function? iconClick,
    required Widget child,
  }) {
    Navigator.push<dynamic>(
        getx.Get.context!,
        PopRoute<dynamic>(
            child: DSPopupView(
                position: position,
                showIcon: showIcon,
                iconPosition: iconPosition,
                styles: styles,
                iconData: iconData,
//                open: open,
                close: close,
                overlayClick: overlayClick,
                iconClick: iconClick,
                child: child)));
    if(open != null){
      open();
    }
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
      required this.iconPosition,
      required this.iconData,
      required this.styles,
//      required this.open,
      required this.close,
      required this.iconClick,
      required this.overlayClick});

  ///位置
  final DSPopupPosition position;

  ///子组件
  final Widget child;

  ///是否显示图标
  final bool showIcon;

  ///图标位置
  final DSPopupIconPosition iconPosition;

  ///自定义图标
  final IconData iconData;

  ///popup样式
  final DSPopupStyles? styles;

  ///关闭触发
  final Function? close;

  ///打开触发
//  final Function? open;

  ///点击遮罩层触发
  final Function? overlayClick;

  ///图标点击
  final Function? iconClick;

  DSPopupStyles get _styles => styles ?? DSPopupStyles();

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
        setState(() {});
      });

    controller!.forward();
  }

  @override
  Widget build(BuildContext context) {
    final Matrix4 matrix4 = Matrix4.translationValues(
      widget.position == DSPopupPosition.left
          ? (animation!.value - 1) * 100
          : widget.position == DSPopupPosition.right
              ? (1 - animation!.value) * 100
              : 0,
      widget.position == DSPopupPosition.top
          ? (animation!.value - 1) * 100
          : widget.position == DSPopupPosition.bottom
              ? (1 - animation!.value) * 100
              : 0,
      0,
    );

    return Container(
      child: GestureDetector(
        onTap: () {
          if(widget.close != null){
            widget.close!();
          }
          if(widget.overlayClick != null){
            widget.overlayClick!();
          }else {
            Navigator.pop(context);
          }
        },
        child: Material(
          color: Color(0x90000000),
          child: DSView(
            styles: widget._styles.getBackgroundStyles(widget.position),
            children: [
              AnimatedBuilder(
                animation: controller!,
                builder: (context, child) {
                  return Transform(
                    transform: matrix4,
                    alignment: Alignment.center,
                    child: child,
                  );
                },
                child: DSTouchable(
                  onPress: () {},
                  child: DSView(
                    styles: widget._styles.getContainerStyles(
                        widget.iconPosition, widget.position, context),
                    children: [
                      if (widget.showIcon)
                        DSView(
                          styles: widget._styles.getIconStyles(
                              widget.position, widget.iconPosition, context),
                          children: [
                            InkWell(
                              onTap: () {
                                if(widget.close != null){
                                  widget.close!();
                                }
                                if(widget.iconClick != null){
                                  widget.iconClick!();
                                }else {
                                  Navigator.pop(context);
                                }
                              },
                              child: DSIcon(
                                widget.iconData,
                                size: widget._styles.activeTheme.iconSize,
                                color: widget._styles.activeTheme.iconColor,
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
                  ),
                ),
              )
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
