import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_button.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_controller.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetDropdownMenuExample)

///dropdownMenu 下拉菜单示例
class DropdownMenuExample extends GetView<dynamic> {
  GlobalKey _globalKey = GlobalKey();

  final DSDropdownMenuController _DMController = DSDropdownMenuController();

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
                GetBuilder<DSDropdownMenuController>(
                    init: DSDropdownMenuController(),
                    builder: (ctl) {
                      return InkWell(
                        onTap: (){
                          ctl.change();
                        },
                        child: Container(
                          width: 100,
                          height: 100,
                          color: ctl.isShow ? Colors.red : Colors.green,
                        ),
                      );
                    }),
                DSDropdownButton(
                  stackKey: _globalKey,
                  title: "点击",
                  controller: _DMController,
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
            controller: _DMController,
            menu: Container(width: MediaQuery.of(context).size.width,height: 300,color: Colors.green,),
          ),
          Positioned(
            top: 165,
              left: 200,
              child: Container(
            width: 100,height: 100,color: Colors.black,
          ))
        ],
      ),
    );
  }
}
