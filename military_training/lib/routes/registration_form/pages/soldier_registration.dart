import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:military_training/commons/styles/colors.dart';
import 'package:military_training/commons/styles/my_icon.dart';
import 'package:military_training/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:military_training/widgets/main_button.dart';
import 'package:military_training/widgets/page_widget.dart';
import 'package:get/get.dart';

/// 军人报名表
class SoldierRegistration extends StatefulWidget {
  ///
  const SoldierRegistration({Key? key}) : super(key: key);

  @override
  _SoldierRegistrationState createState() => _SoldierRegistrationState();
}

class _SoldierRegistrationState extends State<SoldierRegistration> {
  final data = [
    {"title": "头像", "type": "headImage"},
    {"title": "姓名", "type": "input", "hint": "请输入真实姓名（必填）"},
    {
      "title": "手机号码",
      "type": "input",
      "hint": "请输入手机号（必填）",
      "inputType": "number",
    },
    {
      "title": "性别",
      "type": "option",
      "list": [
        {"key": 0, "value": "男"},
        {"key": 1, "value": "女"},
      ]
    },
    {"title": "出生年月", "type": "date", "hint": "请选择（必填）"},
    {"title": "民族", "type": "input", "hint": "请输民族（必填）"},
    {"type": "divider"},
    {"title": "籍贯", "type": "input", "hint": "请输籍贯（必填）"},
    {"title": "文化程度", "type": "input", "hint": "请输文化程度（必填）"},
    {"title": "政治面貌", "type": "input", "hint": "请输政治面貌（必填）"},
    {"title": "兵种", "type": "input", "hint": "请输兵种（必填）"},
    {"title": "入伍时间", "type": "date", "hint": "请选择（必填）"},
    {"title": "退伍时间", "type": "date", "hint": "请选择（必填）"},
    {
      "title": "是否已婚",
      "type": "option",
      "list": [
        {"key": 0, "value": "是"},
        {"key": 1, "value": "否"},
      ]
    },
    {
      "title": "身份证号",
      "type": "input",
      "hint": "请输入身份证号（必填）",
      "inputType": "number",
    },
    {"title": "原部队", "type": "input", "hint": "请输入原部队（必填）"},
    {"title": "家庭地址", "type": "input", "hint": "请输入家庭地址（必填）"},
    {"title": "教官等级", "type": "input", "hint": "请输入教官等级（必填）"},
    {"type": "divider"},
    {"title": "军衔", "type": "input", "hint": "请输入军衔（选填）"},
    {"title": "工作单位", "type": "input", "hint": "请输入工作单位（选填）"},
    {
      "title": "是否全职",
      "type": "option",
      "list": [
        {"key": 0, "value": "是"},
        {"key": 1, "value": "否"},
      ]
    },
    {"type": "divider"},
    {"type": "id"},
    {"type": "divider"},
    {"type": "divider"},
  ];

  @override
  void initState() {
    super.initState();

    for (final temp in data) {
      if (temp["type"] == "input") {
        final controller = TextEditingController();
        temp["controller"] = controller;
      }
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "报名表",
        backgroundColor: DSColors.white,
        body: Column(
          children: [
            Expanded(
                child: SingleChildScrollView(
              child: getContent(),
            )),
            getAction(),
          ],
        ));
  }

  Widget getContent() {
    final list = <Widget>[];
    for (final temp in data) {
      if (temp["type"] == "input") {
        list.add(getInput(temp));
      } else if (temp["type"] == "option") {
        list.add(getOption(temp));
      } else if (temp["type"] == "divider") {
        list.add(Container(
          height: 12,
          color: DSColors.divider,
        ));
      }
    }

    return Column(
      children: list,
    );
  }

  Widget getInput(Map<String, dynamic> item) {
    final inputType =
        item["inputType"] == "number" ? TextInputType.number : null;
    return KeyInputView(
      title: item["title"].toString(),
      controller: item["controller"] as TextEditingController,
      inputType: inputType,
      hint: item["hint"].toString(),
      onChange: (value) {
        item["value"] = value;
      },
    );
  }

  Widget getOption(Map<String, dynamic> item) {
    final temp = Option(
      data: item,
      onChange: (int index, dynamic key) {
        item["value"] = key;
      },
    );
    return KeyValueView(
      title: item["title"].toString(),
      valueView: temp,
    );
  }

  Widget getIdView() {
    return Container(
      color: DSColors.white,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
              child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "身份证背面",
                    style: TextStyle(color: DSColors.title, fontSize: 14),
                  ),
                  const SizedBox(width: 8),
                  AspectRatio(
                    aspectRatio: 17 / 11,
                    child: DSFilePicker(),
                  )
                ],
              ),
            ],
          ))
        ],
      ),
    );
  }

  Widget getAction() {
    return Container(
      margin: EdgeInsets.only(
          left: 12,
          right: 12,
          top: 12,
          bottom: MediaQueryData.fromWindow(window).padding.bottom == 0
              ? 12
              : MediaQueryData.fromWindow(window).padding.bottom),
      child: MainButton(
        title: "提交",
        onTap: () {},
      ),
    );
  }
}

///
class KeyInputView extends StatelessWidget {
  ///
  const KeyInputView({
    Key? key,
    required this.title,
    required this.controller,
    this.isLeft = true,
    this.hint,
    this.hintColor,
    this.hintSize,
    this.inputType,
    this.titleColor,
    this.titleSize,
    this.valueColor,
    this.valueSize,
    this.onChange,
  }) : super(key: key);

  final String title;
  final TextEditingController controller;
  final bool isLeft;
  final String? hint;
  final double? hintSize;
  final Color? hintColor;
  final TextInputType? inputType;
  final Color? titleColor;
  final double? titleSize;
  final Color? valueColor;
  final double? valueSize;
  final Function(String)? onChange;

  @override
  Widget build(BuildContext context) {
    return KeyValueView(
      title: title,
      titleSize: titleSize ?? 16,
      titleColor: titleColor ?? DSColors.title,
      valueView: TextField(
        controller: controller,
        textAlign: isLeft ? TextAlign.start : TextAlign.end,
        keyboardType: inputType,
        style: TextStyle(color: valueColor ?? DSColors.title, fontSize: 16),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(
              color: hintColor ?? DSColors.color_dadee2,
              fontSize: hintSize ?? 16),
        ),
        onChanged: onChange,
      ),
    );
  }
}

///
class KeyValueView extends StatelessWidget {
  ///
  const KeyValueView({
    Key? key,
    this.height = 48,
    this.width = double.infinity,
    this.padding = 12,
    this.title,
    this.titleColor,
    this.titleSize,
    this.value,
    this.valueColor,
    this.valueSize,
    this.titleView,
    this.valueView,
    this.showBorder = true,
    this.showIcon = false,
    this.valueLeft = true,
    this.icon,
    this.onTap,
  }) : super(key: key);

  final double height;
  final double width;
  final double padding;
  final String? title;
  final Color? titleColor;
  final double? titleSize;
  final String? value;
  final Color? valueColor;
  final double? valueSize;
  final Widget? titleView;
  final Widget? valueView;
  final bool showIcon;
  final Widget? icon;
  final bool showBorder;
  final bool valueLeft;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          border:
              Border(bottom: BorderSide(width: 0.5, color: DSColors.divider)),
        ),
        padding: EdgeInsets.symmetric(horizontal: padding),
        child: Row(
          children: [
            titleView ??
                SizedBox(
                  width: 86,
                  child: Text(
                    title ?? "",
                    style: TextStyle(fontSize: titleSize, color: titleColor),
                  ),
                ),
            Expanded(
              child: valueView ??
                  Row(
                    textDirection:
                        valueLeft ? TextDirection.ltr : TextDirection.rtl,
                    children: [
                      Text(
                        value ?? "",
                        style:
                            TextStyle(fontSize: valueSize, color: valueColor),
                      )
                    ],
                  ),
            ),
            if (showIcon)
              icon ??
                  Icon(
                    MyIcon.icon_arrow_right,
                    size: 16,
                    color: DSColors.color_dadee2,
                  ),
          ],
        ),
      ),
    );
  }
}

///
class Option extends StatefulWidget {
  ///
  const Option({
    Key? key,
    required this.data,
    this.onChange,
    this.icon,
    this.checkIcon,
    this.spacing = 30,
  }) : super(key: key);

  /// 数据，key，value键值对
  final Map<String, dynamic> data;

  ///
  final Function(int index, dynamic key)? onChange;

  ///
  final Widget? icon;

  ///
  final Widget? checkIcon;

  /// 间距
  final double spacing;

  @override
  _OptionState createState() => _OptionState();
}

class _OptionState extends State<Option> {
  final index = 99.obs;

  @override
  void initState() {
    super.initState();

    if (widget.data["value"] != null) {
      final list = widget.data["list"] as List;
      for (int i = 0; i < list.length; i++) {
        final temp = list[i] as Map;
        if (temp["value"] == widget.data["value"]) {
          index(i);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = <Widget>[];
    final data = widget.data["list"] as List;
    for (int i = 0; i < data.length; i++) {
      final temp = data[i] as Map;
      list.add(InkWell(
        onTap: () {
          index(i);
          widget.data["value"] = temp["key"].toString();
          if (widget.onChange != null) {
            widget.onChange!(i, temp["key"]);
          }
        },
        child: Obx(() {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              index.value != i
                  ? Icon(
                      Icons.radio_button_unchecked,
                      size: 20,
                      color: DSColors.subTitle,
                    )
                  : Icon(
                      Icons.check_circle,
                      size: 20,
                      color: DSColors.primaryColor,
                    ),
              const SizedBox(width: 6),
              Text(
                temp["value"].toString(),
                style: TextStyle(color: DSColors.title, fontSize: 13),
              )
            ],
          );
        }),
      ));
    }
    return Wrap(
      spacing: widget.spacing,
      children: list,
    );
  }
}
