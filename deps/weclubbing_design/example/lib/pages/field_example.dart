import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design_example/constants/page_keys.dart';

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetFieldExample)

///Field
class FieldExample extends GetView<dynamic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        title: const DSText(data: 'Field 输入框',),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            DSFieldBase(
              hint: "我是标题我是标题",
              value: "11111111111",
              title: "我是标题我是标题",
              isRequired: true,
            ),
            DSFieldBase(
              hint: "我是标题我是标题",
              value: "11111111111",
              title: "我是标题我是标题",
              isRequired: true,
            ),
          ],
        ),
      ),
    );
  }
}
