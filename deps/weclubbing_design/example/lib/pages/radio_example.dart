import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/radio/radio_group.dart';
import 'package:weclubbing_design_example/constants/page_keys.dart';

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetRadioExample)

///单选框示例
class RadioExample extends GetView<dynamic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("radio 单选框"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "水平排列",
            ),
            // DSRadioGroup(
            //   direction: DSRadioGroupDirection.horizontal,
            //   optionList: ["单选框1", "单选框2"],
            // ),
            // const Text(
            //   "禁用状态",
            // ),
            // DSRadioGroup(
            //   direction: DSRadioGroupDirection.horizontal,
            //   disabled: false,
            //   optionList: ["单选框1", "单选框2"],
            // ),
            // const Text(
            //   "自定义形状",
            // ),
            // DSRadioGroup(
            //   labelDisabled: false,
            //   optionList: ["单选框1", "单选框2"],
            // ),
            // DSRadioGroup(
            //   colNum: 3,
            //   optionList: ["单选框1", "单选框2", "单选框3", "单选框4", "单选框5", "单选框6"],
            // ),
          ],
        ),
      ),
    );
  }
}
