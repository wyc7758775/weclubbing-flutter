import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/design_widgets/cell/cell.dart';
import 'package:weclubbing/design_widgets/cell/cell_group.dart';
import 'package:weclubbing/design_widgets/cell/cell_group_styles.dart';
import 'package:weclubbing/design_widgets/cell/cell_types.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/popup/popup.dart';
import 'package:weclubbing/design_widgets/popup/popup_styles.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetPopupExample)

///popup轻提示示例
class PopupExample extends GetView<dynamic> {
  GlobalKey _globalKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSCellGroup(
              title: '基础用法',
              styles: DSCellGroupStyles(
                  containerStyles:
                      DSViewStyles(margin: 0, backgroundColor: Colors.white)),
              children: [
                DSCell(
                  title: '展示弹出层',
                  arrowDirection: CellArrowDirection.right,
                  onPress: () async {
                    DSPopup.show(
                        showIcon: true,
                        iconPosition: DSPopupIconPosition.bottomRight,
                        child: Container(
                          width: 300,
                          height: 200,
                          color: Colors.red,
                        ));
                  },
                ),
              ],
            ),
            DSCellGroup(
              title: '弹出位置',
              styles: DSCellGroupStyles(
                  containerStyles:
                      DSViewStyles(margin: 0, backgroundColor: Colors.white)),
              children: [
                DSCell(
                  title: '顶部弹出',
                  arrowDirection: CellArrowDirection.right,
                  onPress: () async {
                    DSPopup.show(
                        position: DSPopupPosition.top,
                        showIcon: true,
                        iconPosition: DSPopupIconPosition.bottomCenter,
                        child: DSView(
                          styles: DSViewStyles(
                              height: 200,
                              width: MediaQuery.of(context).size.width,
                              backgroundColor: Colors.red),
                        ));
                  },
                ),
                DSCell(
                  title: '底部弹出',
                  arrowDirection: CellArrowDirection.right,
                  onPress: () async {
                    DSPopup.show(
                        iconData: DSIcons.arrow,
                        showIcon: true,
                        styles: DSPopupStyles(
                            containerStyles:
                                DSViewStyles(backgroundColor: Colors.green)),
                        position: DSPopupPosition.bottom,
                        iconPosition: DSPopupIconPosition.bottomLeft,
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          height: 200,
                          color: Colors.green,
                        ));
                  },
                ),
                DSCell(
                  title: '左侧弹出',
                  arrowDirection: CellArrowDirection.right,
                  onPress: () async {
                    DSPopup.show(
                        position: DSPopupPosition.left,
                        showIcon: true,
                        iconPosition: DSPopupIconPosition.topLeft,
                        child: DSView(
                          styles: DSViewStyles(
                              backgroundColor: Colors.blue,
                              width: 200,
                              flex: 1),
                        ));
                  },
                ),
                DSCell(
                  title: '右侧弹出',
                  arrowDirection: CellArrowDirection.right,
                  onPress: () async {
                    DSPopup.show(
                        position: DSPopupPosition.right,
                        showIcon: true,
                        iconPosition: DSPopupIconPosition.bottomRight,
                        child: DSView(
                          styles: DSViewStyles(
                            flex:1,
                            width: 100,
                            backgroundColor: Colors.yellow
                          ),
                        ));
                  },
                ),
                Center(
                  heightFactor: 1.0,
                  child: Container(
                    key: _globalKey,
                    height: 44,
                    decoration: BoxDecoration(
                        border:
                            Border.all(color: Color(0xffe6e6e6), width: 1.0)),
                    child: InkWell(
                      onTap: () {
                        RenderBox renderBox = _globalKey.currentContext!
                            .findRenderObject()! as RenderBox;
                        Rect box = renderBox.localToGlobal(Offset.zero) &
                            renderBox.size;
                        box = Rect.fromCenter(
                            center: box.center,
                            width: box.width,
                            height: box.height);
                        Navigator.push<dynamic>(
                            context,
                            _DropDownMenuRoute<dynamic>(
                                position: box, menuHeight: 300));
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            "空间类型",
                            style: TextStyle(
                                fontSize: 16, color: Color(0xff333333)),
                          ),
                          Icon(Icons.arrow_drop_down,
                              size: 24, color: Color(0xffe6e6e6))
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DropDownMenuRouteLayout extends SingleChildLayoutDelegate {
  final Rect? position;
  final double? menuHeight;

  _DropDownMenuRouteLayout({this.position, this.menuHeight});

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    // TODO: implement getConstraintsForChild
    return BoxConstraints.loose(Size(position!.right - position!.left, 300));
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    // TODO: implement getPositionForChild
    return Offset(0, position!.bottom);
  }

  @override
  bool shouldRelayout(SingleChildLayoutDelegate oldDelegate) {
    // TODO: implement shouldRelayout
    return true;
  }
}

class _DropDownMenuRoute<T> extends PopupRoute<T> {
  final Rect? position;
  final double? menuHeight;

  _DropDownMenuRoute({this.position, this.menuHeight});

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
    // TODO: implement buildPage
    return CustomSingleChildLayout(
      delegate: _DropDownMenuRouteLayout(
          position: position!, menuHeight: menuHeight!),
      child: SizeTransition(
        sizeFactor: Tween<double>(begin: 0.0, end: 1.0).animate(animation),
        child: Container(
          color: Color(0xffff0000),
        ),
      ),
    );
  }

  @override
  // TODO: implement transitionDuration
  Duration get transitionDuration => Duration(milliseconds: 300);
}
