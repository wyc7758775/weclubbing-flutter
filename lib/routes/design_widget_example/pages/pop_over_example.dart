import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing/design_widgets/pop_over/pop_over.dart';
import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';

@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetPopupOverExample)

///dropdownMenu 下拉菜单示例
class PopOverExample extends GetView<dynamic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: Column(
          children: [
            InkWell(
              onTap: (){
                DSPopOver().show(
                  left: 200,top: 100,
                  view: Container(
                    width: 100,
                    height: 50,
                    color: Colors.green,
                    child: const Center(
                      child: Text("嘻嘻"),
                    ),
                  )
                );
              },
                child: Container(
              width: 100,
              height: 50,
              color: Colors.red,
              child: const Center(
                child: Text("显示"),
              ),
            )),
            InkWell(
                onTap: (){
                  DSPopOver().dismiss();
                },
                child: Container(
                  width: 100,
                  height: 50,
                  color: Colors.blue,
                  child: const Center(
                    child: Text("关闭"),
                  ),
                ))
          ],
        ));
  }
}
