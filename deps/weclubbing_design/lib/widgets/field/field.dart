import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'dart:math' as math;

import 'package:weclubbing_design/widgets/field/field_theme.dart';

/// 输入框
class DSFieldBase extends StatefulWidget {
  ///
  DSFieldBase({
    Key? key,
    this.title = "",
    this.value,
    this.hint,
    this.maxLine,
    this.keyName,
    this.maxLength = 500,
    this.focusNode,
    this.showError = false,
    this.isRequired = false,
    this.change,
    this.showMax = false,
  }) : super(key: key) {
    focusNode ??= FocusNode();
  }

  DSFieldBase.simple({
    Key? key,
    this.title = "",
    this.value,
    this.hint,
    this.keyName,
    this.maxLength = 500,
    this.focusNode,
    this.showError = false,
    this.isRequired = false,
    this.showMax = false,
    this.change,
    this.blur,
    this.focus,
  }) {
    maxLine = 1;
  }

  DSFieldBase.area({
    Key? key,
    this.title = "",
    this.value,
    this.hint,
    this.maxLine,
    this.keyName,
    this.maxLength = 500,
    this.focusNode,
    this.showError = false,
    this.isRequired = false,
    this.change,
    this.showMax = false,
    this.blur,
    this.focus,
  }) {}

  /// 标题
  String title;

  /// 值
  String? value;

  /// 提示文字
  String? hint;

  /// 最大行数
  int? maxLine;

  /// 字段名称
  String? keyName;

  /// 最大输入
  int? maxLength;

  /// 是否展示最大输入
  bool showMax;

  /// 是否显示错误信息
  bool showError;

  /// 是否必填
  bool isRequired;

  /// 焦点控制器
  FocusNode? focusNode;

  /// 获取焦点
  Function? focus;

  /// 失去焦点
  Function? blur;

  /// 文字改变
  Function(String text)? change;

  @override
  _DSFieldBaseState createState() => _DSFieldBaseState();
}

class _DSFieldBaseState extends State<DSFieldBase> {
  GlobalKey titleKey = GlobalKey();
  GlobalKey fieldKey = GlobalKey();

  double titleHeight = 14;
  double fieldHeight = 0;

  /// 是否输入
  bool entered = false;

  String? title;

  TextEditingController controller = TextEditingController();

  FocusNode focusNode = FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration.zero, () {
      fieldHeight = (fieldKey.currentContext!.findRenderObject() as RenderBox)
          .size
          .height;
      setState(() {});
    });

    widget.focusNode!.addListener(() {
      if (widget.focusNode!.hasFocus) {
        if (widget.focus != null) {
          widget.focus!();
        }
        setState(() {});
      } else {
        if (widget.blur != null) {
          widget.blur!();
        }
        entered = true;
        setState(() {});
      }
    });
  }

  void setValue() {
    if (fieldHeight != 0) {
      controller.text = widget.value ?? "";
    } else {
      Future.delayed(const Duration(microseconds: 100), () {
        setValue();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final fieldThemeData = DSFieldTheme.of(context);

    if (title != widget.title && widget.title.isNotEmpty) {
      title = widget.title;
      Future.delayed(const Duration(microseconds: 100), () {
        titleHeight = (titleKey.currentContext!.findRenderObject() as RenderBox)
            .size
            .height;
        setState(() {});
      });
    }
    if (widget.value != controller.text) {
      setValue();
    }

    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
          vertical: fieldThemeData.paddingVertical!,
          horizontal: fieldThemeData.paddingHorizontal!),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.title.isNotEmpty)
            Container(
              key: titleKey,
              constraints:
                  BoxConstraints(minHeight: math.max(titleHeight, fieldHeight)),
              width: fieldThemeData.titleWidth,
              child: Center(
                child: Wrap(
                  children: [
                    DSText(
                      data: widget.title,
                      style: TextStyle(
                          fontSize: fieldThemeData.titleSize,
                          color: fieldThemeData.titleColor),
                    )
                  ],
                ),
              ),
            ),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(
                  left: widget.title.isNotEmpty
                      ? fieldThemeData.paddingContent!
                      : 0),
              constraints: BoxConstraints(minHeight: titleHeight),
              decoration: BoxDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          focusNode: widget.focusNode,
                          controller: controller,
                          key: fieldKey,
                          maxLines: null,
                          style: TextStyle(
                              color: fieldThemeData.inputColor,
                              fontSize: fieldThemeData.inputSize),
                          decoration: InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                              hintText: widget.hint,
                              hintStyle: TextStyle(
                                  color: fieldThemeData.hintColor,
                                  fontSize: fieldThemeData.hintSize),
                              contentPadding: EdgeInsets.zero),
                          onChanged: (details) {
                            widget.value = details;
                            if (widget.change != null) {
                              widget.change!(details);
                            }
                            setState(() {});
                          },
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      showError(fieldThemeData),
                      showMax(fieldThemeData)
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget showError(DSFieldThemeData fieldThemeData) {
    String error = "";
    String max = "";
    if (controller.text.isEmpty &&
        widget.isRequired &&
        widget.showError &&
        entered) {
      error = "必填项不得为空";
    }
    if (controller.text.length > widget.maxLength! && widget.showError) {
      max = "${widget.keyName ?? ""}${"最多可输入${widget.maxLength!}字"}";
    }

    Widget res = Container();
    if (error.isNotEmpty) {
      res = Container(
        child: DSText(
          data: error,
          style: TextStyle(
              color: fieldThemeData.errorColor,
              fontSize: fieldThemeData.errorSize),
        ),
      );
    } else if (max.isNotEmpty) {
      res = Container(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              color: fieldThemeData.errorColor,
              size: 12,
            ),
            const SizedBox(
              width: 4,
            ),
            DSText(
              data: max,
              style: TextStyle(
                color: fieldThemeData.errorColor,
                fontSize: fieldThemeData.errorSize,
              ),
            )
          ],
        ),
      );
    }
    return res;
  }

  Widget showMax(DSFieldThemeData fieldThemeData) {
    return widget.showMax
        ? DSText(
            data: "${controller.text.length}/${widget.maxLength}",
            style: TextStyle(
                color: (controller.text.length > widget.maxLength!)
                    ? fieldThemeData.lengthErrorColor
                    : fieldThemeData.lengthColor,
                fontSize: fieldThemeData.lengthSize),
          )
        : Container();
  }
}
