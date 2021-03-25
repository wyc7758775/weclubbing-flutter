
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_option.dart';

import 'dropdown_header.dart';
import 'dropdown_menu_controller.dart';
import 'dropdown_menu_popup.dart';

///下拉菜单组合
class DSDropdownMenu extends StatefulWidget{

  ///菜单内容列表
  List<DSDropdownMenuItem>? itemList;

  ///内容组件
  Widget? child;

  ///点击选项回调
  Function(int)? optionClick;

  ///构造函数
  DSDropdownMenu({
    Key? key,
    this.itemList,
    this.child,
    this.optionClick,
  }):super(key: key);

  @override
  State<StatefulWidget> createState() => _DSDropdownMenuState();

}

class _DSDropdownMenuState extends State<DSDropdownMenu>{

  final GlobalKey _globalKey = GlobalKey();

  final DSDropdownMenuController _dropdownMenuController = DSDropdownMenuController();

  int optionSelected = -1;

  final GlobalKey _temp = GlobalKey();

  @override
  Widget build(BuildContext context) {

    return Stack(
      key: _globalKey,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSDropdownHeader(
              items: (widget.itemList??[]).map<DSDropDownHeaderItem>((item){
                return DSDropDownHeaderItem(item.title!);
              }).toList(),
              stackKey: _globalKey,
              controller: _dropdownMenuController,
            ),
            widget.child ?? DSView()
          ],
        ),
        DSDropdownMenuPopup(
//          isShowOverlay: true,
          controller: _dropdownMenuController,
          animationMilliseconds: 300,
          dropdownMenuChanging: (isShow, index) {
          },
          dropdownMenuChanged: (isShow, index) {
          },
          menus:(widget.itemList??[]).map((item){
            return DSDropdownMenuPopupBuilder(
                dropDownHeight: 400,
                dropDownWidget: getMenuPopup(item));
          }).toList()
        )
      ],
    );
  }
  
  Widget getMenuPopup(DSDropdownMenuItem item){
    
    List<Widget> list = [];
    
    if(item.options != null){

      for(var i=0;i<item.options!.length;i++){
        String title = item.options![i];
        list.add(DSDropdownMenuOption(title: title,checked: optionSelected == i,clickBack: (){
          optionSelected = i;
          setState(() {

          });
          if(widget.optionClick != null){
            widget.optionClick!(i);
          }
        },));
      }

    }

    if(item.menu != null){
      list.add(item.menu!);
    }
    
    return Column(
      key: _temp,
      children: list,
    );
  }

}

///菜单内容
class DSDropdownMenuItem{

  ///标题
  String? title;
  ///选项列表
  List<String>? options;
  ///点击选项回调
  Function(int)? optionClick;
  ///展示菜单
  Widget? menu;

  ///构造
  DSDropdownMenuItem({this.title,this.optionClick,this.options,this.menu}):assert(title != null);

}