import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_header.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_controller.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetDropdownMenuExample)

///dropdownMenu 下拉菜单示例
class DropdownMenuExample extends GetView<dynamic> {
  GlobalKey _globalKey = GlobalKey();
  DSDropdownMenuController _dropdownMenuController = DSDropdownMenuController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        key: _globalKey,
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: (){
                    _dropdownMenuController.hide();
                  },
                  child: Container(
                    width: 100,
                    height: 100,
                    color: Colors.green,
                  ),
                ),
                DSDropdownHeader(
                  // 下拉的头部项，目前每一项，只能自定义显示的文字、图标、图标大小修改
                  items: [
                    DSDropDownItem('全城'),
                    DSDropDownItem('品牌'),
                    DSDropDownItem('哈哈'),
                  ],
                  // GZXDropDownHeader对应第一父级Stack的key
                  stackKey: _globalKey,
                  // controller用于控制menu的显示或隐藏
                  controller: _dropdownMenuController,
                  // 当点击头部项的事件，在这里可以进行页面跳转或openEndDrawer
//                  onItemTap: (index) {
//                    if (index == 3) {
//                      _dropdownMenuController.hide();
//                      _scaffoldKey.currentState.openEndDrawer();
//                    }
//                  },
//                // 头部的高度
//                height: 40,
//                // 头部背景颜色
//                color: Colors.red,
//                // 头部边框宽度
//                borderWidth: 1,
//                // 头部边框颜色
//                borderColor: Color(0xFFeeede6),
//                // 分割线高度
//                dividerHeight: 20,
//                // 分割线颜色
//                dividerColor: Color(0xFFeeede6),
//                // 文字样式
//                // 图标大小
//                iconSize: 20,
//                // 图标颜色
//                iconColor: Color(0xFFafada7),
//                // 下拉时图标颜色
//                iconDropDownColor: Theme.of(context).primaryColor,
                ),
                Container(
                    width: MediaQuery.of(context).size.width,height: 200,color: Colors.yellow
                ),
                Container(
                    width: MediaQuery.of(context).size.width,height: 200,color: Colors.orange
                ),
                Container(
                    width: MediaQuery.of(context).size.width,height: 200,color: Colors.green
                ),
                Container(
                    width: MediaQuery.of(context).size.width,height: 200,color: Colors.grey
                ),
                Container(
                    width: MediaQuery.of(context).size.width,height: 200,color: Colors.blue
                ),
                Container(
                    width: MediaQuery.of(context).size.width,height: 200,color: Colors.black
                ),
              ],
            ),
          ),
          DSDropdownMenu(
            controller: _dropdownMenuController,
            animationMilliseconds: 300,
            dropdownMenuChanging: (isShow, index) {
            },
            dropdownMenuChanged: (isShow, index) {
            },
            menus: [
              DSDropdownMenuBuilder(
                  dropDownHeight: 40 * 8.0,
                  dropDownWidget: Container(
                    height: 320,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.red,
                  )),
              DSDropdownMenuBuilder(
                  dropDownHeight: 40 * 8.0,
                  dropDownWidget: Container(
                    height: 320,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.yellow,
                  )),
              DSDropdownMenuBuilder(
                  dropDownHeight: 40.0 * 90,
                  dropDownWidget: Container(
                    height: 360,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.blue,
                  )),
            ],
          )
        ],
      ),
    );
  }
}
