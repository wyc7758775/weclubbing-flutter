import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/get_x/get_x.dart' as getx;
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_controller.dart';
import 'package:weclubbing/design_widgets/icon/icon_data.dart';

import 'dropdown_menu_styles.dart';

///对齐方式
enum DSDropdownMenuAlign {
  spaceAround,
  spaceBetween,
  expanded,
  end,
  start,
  center
}

///下拉菜单
class DSDropdownButton extends StatefulWidget {
  ///下拉菜单
  DSDropdownButton({
    Key? key,
    this.stackKey,
    this.styles,
    this.title,
    this.openIcon,
    this.closeIcon,
    this.align = DSDropdownMenuAlign.center,
    this.controller,
    this.menu,
    this.widget,
  })  : super(key: key){
  }

  GlobalKey? stackKey;

  ///自定义主题样式
  DSDropdownMenuStyles? styles;

  ///按钮文字
  String? title;

  ///展开图标
  DSIconData? openIcon;

  ///收起图标
  DSIconData? closeIcon;

  ///自定义展示内容
  Widget? widget;

  ///是否禁用
  bool? disable;

  ///对齐方式
  DSDropdownMenuAlign? align;

  ///展示菜单
  Widget? menu;

  ///控制器
  DSDropdownMenuController? controller;

  DSDropdownMenuStyles get _styles => styles ?? DSDropdownMenuStyles();

  @override
  State<StatefulWidget> createState() {
    return _DSDropdownButtonState();
  }
}

class _DSDropdownButtonState extends State<DSDropdownButton> {

  DSDropdownMenuController? _controller;

  GlobalKey myKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final List<Widget> children = [];
    if (widget.widget != null) {
      children.add(widget.widget!);
    } else {
      children.add(DSTextView(
        text: widget.title,
        styles: widget._styles.getLabelStyles(widget.controller!.isShow),
      ));
      children.add(DSIcon(
        widget.controller!.isShow ? DSIcons.arrowUp : DSIcons.arrowDown,
        size: widget._styles.activeTheme.iconSize,
        color: widget.controller!.isShow
            ? widget._styles.activeTheme.iconSelectedColor
            : widget._styles.activeTheme.iconColor,
      ));
    }

    return GetBuilder<DSDropdownMenuController>(
        init: DSDropdownMenuController(),
        builder: (ctl) {

          _controller = ctl;

          return DSTouchable(
            key: myKey,
            onPress: () {

              final RenderBox overlay = widget.stackKey!.currentContext!.findRenderObject() as RenderBox;

              final RenderBox dropDownItemRenderBox = myKey.currentContext!.findRenderObject() as RenderBox;

              var position = dropDownItemRenderBox.localToGlobal(Offset.zero, ancestor: overlay);

              var size = dropDownItemRenderBox.size;

              ctl.showHeight = size.height + position.dy;

              ctl.change();
            },
            child: DSView(
              styles: widget._styles.getContainerStyles(widget.align!),
              children: children,
            ),
          );
        });
  }
}
