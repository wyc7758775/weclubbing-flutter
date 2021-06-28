import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/collapse/collapse.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design_example/constants/page_keys.dart';

@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetDSCollapseExample)
class DSCollapseExample extends GetView<dynamic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const DSText(data: "collapse 折叠面板"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 45,
              padding: EdgeInsets.only(left: 20,),
              child: Row(
                children: [
                  DSText(data:"基础样式"),
                ],
              ),
            ),
            DSCollapse(
              count: 5,
              childCount: [2,3,4,3,2],
              statueList: [true,true,true,false,false],
              headBuilder: (context,index,isCheck){
                return Container(
                  height: 50,
                  color: Colors.grey[200],
                  child: Row(
                    children: [
                      DSText(data: "标题{$index}",)
                    ],
                  ),
                );
              },
              childBuilder: (context,index,isCheck){
                return Container(
                  height: 60,
                  child: Center(child: DSText(data:"内容{$index}"),),
                );
              },
            ),
            Container(
              height: 45,
              padding: EdgeInsets.only(left: 20,),
              child: Row(
                children: [
                  DSText(data:"手风琴"),
                ],
              ),
            ),
            DSCollapse(
              count: 5,
              accordion: true,
              childCount: [2,3,4,3],
              statueList: [true,true,true,false],
              headBuilder: (context,index,isCheck){
                return Container(
                  height: 50,
                  color: Colors.grey[200],
                  child: Row(
                    children: [
                      DSText(data: "标题{$index}",)
                    ],
                  ),
                );
              },
              childBuilder: (context,index,isCheck){
                return Container(
                  height: 60,
                  child: Center(child: DSText(data:"内容{$index}"),),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
