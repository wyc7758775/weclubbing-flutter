
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_header.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_option.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_popup.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_controller.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetDropdownMenuExample2)

///dropdownMenu 下拉菜单示例
class DropdownMenuExample2 extends GetView<dynamic> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            DSDropdownMenu(
              optionClick: (index){

              },
              itemList: [
                DSDropdownMenuItem(
                    title: "哈哈",
                    options: ["哈哈","嘻嘻","呵呵"],
                  menu: Container(
                    height: 250,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.red,
                  )
                ),
                DSDropdownMenuItem(
                    title: "嘻嘻",
                    options: ["哈哈","嘻嘻","呵呵"],
                  menu: Container(
                    height: 250,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.yellow,
                  )
                ),
                DSDropdownMenuItem(
                    title: "呵呵",
                    options: ["哈哈","嘻嘻","呵呵"],
                  menu: Container(
                    width: MediaQuery.of(context).size.width,
                    color: Colors.blue,
                    height: 165,
                    child: Column(
                      children: [
                        Container(
                          child: Column(
                            children: [
                              Container(
                                height: 50,
                                child:Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("aaa"),
                                    Switch(value: true, onChanged: (check){})
                                  ],
                                ),
                              ),
                              Container(
                                height: 50,
                                child:Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("bbb"),
                                    Switch(value: false, onChanged: (check){})
                                  ],
                                ),
                              ),
                              Container(
                                height: 40,
                                margin: EdgeInsets.only(left: 20,right: 20),
                                color: Colors.red,
                                child:Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text("aaa"),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )

//                          DSDropdownMenuOption(title: "aaaa",checked: true,clickBack: (){
//                          }),
//                          DSDropdownMenuOption(title: "bbb",checked: true,clickBack: (){
//                          }),
//                          DSDropdownMenuOption(title: "cccc",checked: true,clickBack: (){
//                          })
                      ],
                    ),
                  )
                )
              ],
              child: Column(
                children: [

                  Container(
                      width: MediaQuery.of(context).size.width,height: 200,color: Colors.red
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
            )
          ],
        ),
      ),
    );
  }
}
