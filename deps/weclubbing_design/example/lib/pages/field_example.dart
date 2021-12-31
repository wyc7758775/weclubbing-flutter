import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetFieldExample)
class FieldExample extends GetView<dynamic> {
  String value =
      "12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Field 输入框',
        ),
      ),
      body: SingleChildScrollView(
        child: DSFieldTheme(
          data: DSFieldThemeData(),
          child: Column(
            children: [
              getTemple1(),
              getTemple2(),
              getTemple3(),
              getTemple4(),
              getTemple5(),
              getTemple6(),
              getTemple7(),
              getTemple8(),
              getTemple9(),
              getTemple10(),
            ],
          ),
        ),
      ),
    );
  }

  Widget getTemple1() {
    return Column(
      children: [
        DSField(
          hint: "预设内容(必填)",
          title: "标题文本",
          isRequired: true,
          showError: true,
          change: (text) {},
        ),
        DSField(
          hint: "预设内容(选填)",
          title: "标题文本",
          change: (text) {},
        ),
        DSField(
          hint: "预设内容(选填)",
          title: "标题文本",
          value: "已输入内容",
          change: (text) {},
        ),
      ],
    );
  }

  Widget getTemple2() {
    return DSFieldTheme(
      data: DSFieldThemeData(titleWidth: 70, paddingContent: 10),
      child: Column(
        children: [
          DSField(
            hint: "预设内容(必填)",
            title: "标题",
            isRequired: true,
            showError: true,
            change: (text) {},
          ),
          DSField(
            hint: "预设内容(必填)",
            title: "标题",
            isRequired: true,
            showError: true,
            change: (text) {},
          ),
          DSField(
            hint: "预设内容(必填)",
            title: "标题文",
            isRequired: true,
            showError: true,
            change: (text) {},
          ),
          DSField(
            hint: "预设内容(必填)",
            title: "标题文本",
            isRequired: true,
            showError: true,
            change: (text) {},
          ),
          DSField(
            hint: "预设内容(必填)",
            title: "标题文本字",
            isRequired: true,
            showError: true,
            change: (text) {},
          ),
        ],
      ),
    );
  }

  Widget getTemple3() {
    return Column(
      children: [
        DSField(
          hint: "预设内容",
          title: "标题文本标题文本",
          isRequired: true,
          showError: true,
          change: (text) {},
        ),
        DSField(
          hint: "预设内容",
          title: "标题文本标题文本",
          value: "已输入内容",
          isRequired: true,
          showError: true,
          change: (text) {},
        ),
        DSField(
          hint: "预设内容",
          title: "标题文本标题文本",
          value:
              "已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容",
          isRequired: true,
          showError: true,
          change: (text) {},
        ),
      ],
    );
  }

  Widget getTemple4() {
    return Column(
      children: [
        DSField(
          hint: "预设内容(必填)",
          isRequired: true,
          showError: true,
          change: (text) {},
        ),
        DSField(
          hint: "预设内容(选填)",
          change: (text) {},
        ),
        DSField(
          hint: "预设内容(选填)",
          value: "已输入内容",
          change: (text) {},
        ),
      ],
    );
  }

  Widget getTemple5() {
    return Column(
      children: [
        DSFieldTheme(
          data: DSFieldThemeData(
            areaColor: Colors.white,
            areaPadding: 0,
          ),
          child: DSField(
            hint: "预设内容",
            type: DSFieldType.area,
            maxLength: 100,
            showMax: true,
          ),
        ),
        DSFieldTheme(
          data: DSFieldThemeData(
              areaColor: Colors.white, areaPadding: 0, areaHeight: 40),
          child: DSField(
            hint: "预设内容",
            type: DSFieldType.area,
            maxLength: 100,
            maxLine: 3,
            showMax: true,
            value: "已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容",
          ),
        ),
        DSFieldTheme(
          data: DSFieldThemeData(
            areaPadding: 10,
          ),
          child: DSField(
            hint: "预设内容",
            type: DSFieldType.area,
            maxLength: 100,
            showMax: true,
          ),
        ),
        DSFieldTheme(
          data: DSFieldThemeData(areaPadding: 10, areaHeight: 40),
          child: DSField(
            hint: "预设内容",
            type: DSFieldType.area,
            maxLength: 100,
            maxLine: 3,
            showMax: true,
            value: "已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容",
          ),
        ),
      ],
    );
  }

  Widget getTemple6() {
    return Column(
      children: [
        DSField(
          hint: "预设内容(必填)",
          title: "标题文本",
          isRequired: true,
          showError: true,
          change: (text) {},
        ),
        DSField(
          hint: "预设内容(选填)",
          title: "标题文本",
          value: "我这里最大长度为10个字",
          maxLength: 10,
          showError: true,
          change: (text) {},
        ),
        DSField(
          hint: "预设内容(必填)",
          title: "标题文本标题文本",
          isRequired: true,
          showError: true,
          change: (text) {},
        ),
        DSField(
          hint: "预设内容(必填)",
          title: "标题文本标题文本",
          value: "很多很多字的，超过两行了的很多很多字的，超过两行了的很多很多字的，超过两行了的很多很多字的，超过两行了的",
          isRequired: true,
          showError: true,
          maxLength: 20,
          change: (text) {},
        ),
      ],
    );
  }

  Widget getTemple7() {
    return Column(
      children: [
        DSField(
          hint: "预设内容(必填)",
          isRequired: true,
          showError: true,
          change: (text) {},
        ),
        DSField(
          hint: "预设内容(选填)",
          value: "我这里最大长度为10个字",
          maxLength: 10,
          showError: true,
          change: (text) {},
        ),
        DSFieldTheme(
          data: DSFieldThemeData(
            areaColor: Colors.white,
            areaPadding: 0,
          ),
          child: DSField(
            hint: "预设内容(必填)",
            value:
                "已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容",
            isRequired: true,
            showError: true,
            showMax: true,
            maxLength: 100,
            type: DSFieldType.area,
            change: (text) {},
          ),
        ),
        DSField(
          hint: "预设内容(必填)",
          value:
              "已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容已输入内容",
          isRequired: true,
          showError: true,
          showMax: true,
          maxLength: 100,
          type: DSFieldType.area,
          change: (text) {},
        )
      ],
    );
  }

  Widget getTemple8() {
    return Column(
      children: [
        DSField.password(
          maxLength: 6,
          value: "123456",
        ),
        DSField.password(
          maxLength: 6,
          value: "123456",
          showPassword: false,
        ),
        DSField.password(
          maxLength: 6,
          isBorder: true,
          value: "123",
        ),
        DSField.password(
          maxLength: 6,
          isBorder: true,
          showPassword: false,
          value: "123",
        ),
      ],
    );
  }

  Widget getTemple9() {
    return Column(
      children: [
        DSField.code(
          hint: "请输入验证码",
          value: "",
        ),
        DSField.code(
          hint: "请输入验证码",
          title: "验证码",
        ),
      ],
    );
  }

  Widget getTemple10() {
    return Column(
      children: [
        DSField(
          hint: "预设内容(必填)",
          value: "",
          leftWidget: Row(
            children: [
              Icon(Icons.directions_car),
              Text(
                "标题文本",
              ),
            ],
          ),
        ),
        DSField(
          hint: "预设内容(必填)",
          value: "",
          leftWidget: Row(
            children: [
              Text(
                "标题文本",
              ),
              Icon(Icons.directions_car),
            ],
          ),
          rightWidget: Container(
            width: 50,
            height: 30,
            color: Colors.blue,
            child: Center(
              child: Text("按钮"),
            ),
          ),
        ),
      ],
    );
  }
}
