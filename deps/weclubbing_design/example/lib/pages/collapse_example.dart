import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/collapse/collapse.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: DesignWidgetExamplePageKeys.designWidgetDSCollapseExample)
class DSCollapseExample extends GetView<dynamic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("collapse 折叠面板"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 45,
              padding: EdgeInsets.only(
                left: 20,
              ),
              child: Row(
                children: [
                  Text("基础样式"),
                ],
              ),
            ),
            DSCollapse(
              count: 5,
              statueList: [true, true, true, false, false],
              headBuilder: (context, index, isCheck) {
                return Container(
                  height: 50,
                  color: Colors.grey[200],
                  child: Row(
                    children: [
                      Text(
                        "标题{$index}",
                        style: TextStyle(fontSize: 16),
                      )
                    ],
                  ),
                );
              },
              childBuilder: (context, index, isCheck) {
                return Container(
                  height: 60,
                  child: Center(
                    child: Text("内容{$index}"),
                  ),
                );
              },
            ),
            Container(
              height: 45,
              padding: EdgeInsets.only(
                left: 20,
              ),
              child: Row(
                children: [
                  Text("手风琴"),
                ],
              ),
            ),
            DSCollapse(
              count: 5,
              accordion: true,
              statueList: [true, true, true, false],
              headBuilder: (context, index, isCheck) {
                return Container(
                  height: 50,
                  color: Colors.grey[200],
                  child: Row(
                    children: [
                      Text(
                        "标题{$index}",
                      )
                    ],
                  ),
                );
              },
              childBuilder: (context, index, isCheck) {
                return Container(
                  height: 60,
                  child: Center(
                    child: Text("内容{$index}"),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
