import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';
import 'package:weclubbing_design_example/constants/page_keys.dart';

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetFieldExample)

///Field
class FieldExample extends GetView<dynamic> {
  String value = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        title: const DSText(
          data: 'Field 输入框',
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // DSFieldBase(
            //   hint: "我是标题我是标题",
            //   value: value,
            //   title: "我是标题我是标题",
            //   isRequired: true,
            //   showError: true,
            //   maxLength: 20,
            //   showMax: true,
            //   change: (text) {
            //     value = text;
            //   },
            // ),
            // DSFieldBase(
            //   hint: "我是标题我是标题",
            //   value: value,
            //   title: "我是标题我是标题",
            //   isRequired: true,
            //   showError: true,
            //   // maxLength: 20,
            //   // showMax: true,
            //   change: (text) {
            //     value = text;
            //   },
            // ),
            DSFieldTheme(data: DSFieldThemeData(
              titleColor: Colors.red
            ), child: DSFieldBase(
              hint: "我是标题我是标题",
              title: "啦啦啦啦",
              value: value,
              isRequired: true,
              showError: true,
              maxLength: 20,
              showMax: true,
              change: (text) {
                value = text;
              },
            ),),
          ],
        ),
      ),
    );
  }
}
