import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/radio/radio.dart';
import 'package:weclubbing_design/widgets/radio/radio_group.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetRadioExample)

///单选框示例
class RadioExample extends GetView<dynamic> {
  bool checkBoxValueA = true;

  final List<String> temp = ["1", "2", "3", "4", "5"];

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
            DSRadio(
              value: checkBoxValueA,
              onChanged: (value) {
                checkBoxValueA = value!;
              },
              title: const Text(
                "icon",
                overflow: TextOverflow.ellipsis,
              ),
              // isDisable: true,
              // direction: CheckBoxDirection.right,
            ),
            DSRadio(
              value: checkBoxValueA,
              onChanged: (value) {
                checkBoxValueA = value!;
              },
              title: const Icon(Icons.home),
              // isDisable: true,
              // direction: CheckBoxDirection.right,
            ),
            Text(
              "单选框组",
            ),
            DSRadioGroup(
              direction: Axis.horizontal,
              onChange: (value) {
                print('print 17:40: ${temp[value!]}');
              },
              labelDirection: CheckerLabelDirection.left,
              optionList: temp,
              index: 1,
              // isDisable: true,
            ),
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
