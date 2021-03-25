import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_header.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_popup.dart';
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
                  items: [
                    DSDropDownHeaderItem('全城'),
                    DSDropDownHeaderItem('品牌'),
                    DSDropDownHeaderItem('哈哈'),
                  ],
                  stackKey: _globalKey,
                  controller: _dropdownMenuController,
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
          DSDropdownMenuPopup(
//            isShowOverlay: true,
            controller: _dropdownMenuController,
            animationMilliseconds: 300,
            dropdownMenuChanging: (isShow, index) {
            },
            dropdownMenuChanged: (isShow, index) {
            },
            menus: [
              DSDropdownMenuPopupBuilder(
                  dropDownHeight: 40 * 8.0,
                  dropDownWidget: Container(
                    height: 320,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.red,
                  )),
              DSDropdownMenuPopupBuilder(
                  dropDownHeight: 40 * 8.0,
                  dropDownWidget: Container(
                    height: 320,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.yellow,
                  )),
              DSDropdownMenuPopupBuilder(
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
