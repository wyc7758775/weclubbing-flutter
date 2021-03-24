
import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_controller.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_theme.dart';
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
class DSDropdownMenu extends StatefulWidget {
  ///下拉菜单
  DSDropdownMenu({
    this.key,
    this.styles,
    this.title,
    this.openIcon,
    this.closeIcon,
    this.align = DSDropdownMenuAlign.center,
    this.controller,
    this.menu,
    this.widget,
  })  : assert(key is GlobalKey),
        super(key: key) {
    key ??= GlobalKey();

    if (controller == null) {
      controller = DSDropdownMenuController();
      controller!.key = key;
    }
  }

  GlobalKey? key;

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
    return _DSDropdownMenuState();
  }
}

class _DSDropdownMenuState extends State<DSDropdownMenu> {
  ///选中状态
  bool show = false;

  @override
  Widget build(BuildContext context) {

    final List<Widget> children = [];
    if(widget.widget != null){
      children.add(widget.widget!);
    }else{
      children.add(DSTextView(
        text: widget.title,
        styles: widget._styles.getLabelStyles(show),
      ));
      children.add(DSIcon(
        show ? DSIcons.arrowUp : DSIcons.arrowDown,
        size: widget._styles.activeTheme.iconSize,
        color: show
            ? widget._styles.activeTheme.iconSelectedColor
            : widget._styles.activeTheme.iconColor,
      ));
    }

    return DSTouchable(
      onPress: (){
        if(show){
          widget.controller!.dismiss();
        }else{
          show = !show;
          widget.controller!.show(menu: widget.menu,callBack: (){
            show = !show;
            setState(() {

            });
          });
        }
        setState(() {

        });
      },
      child: DSView(
        styles: widget._styles.getContainerStyles(widget.align!),
        children: children,
      ),
    );
  }
}
