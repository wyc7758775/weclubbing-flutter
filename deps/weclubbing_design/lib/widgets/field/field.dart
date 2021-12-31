import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

/// 输入框类型
enum DSFieldType {
  /// 输入框
  input,

  /// 文本域  若输入框外没有可滚动组件，则需添加maxLine，默认为4
  area,

  /// 密码圆框
  passwordRect,

  /// 密码下边
  passwordBorder,

  /// 验证码
  code,
}

///
// ignore: camel_case_types
typedef CodeClick = bool Function();

/// 输入框
class DSField extends StatefulWidget {
  ///
  DSField({
    Key? key,
    this.type = DSFieldType.input,
    this.title = "",
    this.value,
    this.hint,
    this.maxLine,
    this.keyName,
    this.maxLength = 500,
    this.focusNode,
    this.showError = false,
    this.isRequired = false,
    this.leftWidget,
    this.rightWidget,
    this.change,
    this.showMax = false,
    this.keyboarType,
    this.codeClick,
    this.controller,
  }) : super(key: key) {
    focusNode ??= FocusNode();
  }

  DSField.input({
    this.title,
    this.textAlign = TextAlign.start,
    this.value,
    this.hint,
    this.maxLine = 1,
    this.keyName,
    this.maxLength = 500,
    this.focusNode,
    this.showError = false,
    this.isRequired = false,
    this.change,
    this.showMax = false,
    this.keyboarType,
    this.controller,
    this.rightWidget,
  }) {
    focusNode ??= FocusNode();
    type = DSFieldType.input;
  }

  /// 文本域
  DSField.area({
    this.textAlign = TextAlign.start,
    this.title,
    this.value,
    this.hint,
    this.maxLine = 4,
    this.keyName,
    this.maxLength = 500,
    this.focusNode,
    this.showError = false,
    this.isRequired = false,
    this.change,
    this.showMax = false,
    this.controller,
    this.keyboarType,
  }) {
    focusNode ??= FocusNode();
    type = DSFieldType.area;
  }

  /// 验证码
  DSField.code(
      {this.hint, this.title, this.value, this.codeClick, this.change}) {
    type = DSFieldType.code;
    title ??= "";
    focusNode ??= FocusNode();
  }

  /// 密码
  DSField.password({
    this.maxLength,
    this.change,
    this.value,
    bool isBorder = false,
    bool showPassword = true,
    bool visible = false,
  }) {
    if (isBorder) {
      type = DSFieldType.passwordBorder;
    } else {
      type = DSFieldType.passwordRect;
    }
    isRequired ??= showPassword;
    maxLength ??= 6;
    focusNode ??= FocusNode();
    keyboarType = visible ? TextInputType.text : TextInputType.visiblePassword;
  }

  /// 文本框类型
  DSFieldType? type;

  /// 文本框控制器
  TextEditingController? controller;

  /// 键盘类型
  TextInputType? keyboarType;

  /// 对齐方式
  TextAlign? textAlign;

  /// 标题
  String? title;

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
  bool? showMax;

  /// 是否显示错误信息
  bool? showError;

  /// 是否必填
  bool? isRequired;

  /// 左边组件
  Widget? leftWidget;

  /// 右边组件
  Widget? rightWidget;

  /// 焦点控制器
  FocusNode? focusNode;

  /// 获取焦点
  Function? focus;

  /// 失去焦点
  Function? blur;

  /// 文字改变
  Function(String text)? change;

  /// 验证码点击按钮回调
  CodeClick? codeClick;

  @override
  _DSFieldState createState() => _DSFieldState();
}

class _DSFieldState extends State<DSField> {
  GlobalKey titleKey = GlobalKey();
  GlobalKey fieldKey = GlobalKey();

  double titleHeight = 14;
  double fieldHeight = 0;

  /// 是否输入
  bool entered = false;

  String? title;

  late TextEditingController controller;

  FocusNode focusNode = FocusNode();

  /// 验证码倒计时60秒
  int count = 0;

  List<TextEditingController> controllerList = [];

  List<FocusNode> focusList = [];

  @override
  void initState() {
    super.initState();

    controller = widget.controller ?? TextEditingController();

    if (widget.type == DSFieldType.passwordRect ||
        widget.type == DSFieldType.passwordBorder) {
      for (int i = 0; i < widget.maxLength!; i++) {
        controllerList.add(TextEditingController());
        focusList.add(FocusNode());
      }
    } else if (widget.type != DSFieldType.code) {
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
  }

  void setValue() {
    if (fieldHeight != 0) {
      controller.text = widget.value ?? "";
      controller.selection = TextSelection.fromPosition(TextPosition(
          affinity: TextAffinity.downstream, offset: controller.text.length));
    } else {
      Future.delayed(const Duration(microseconds: 100), () {
        setValue();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final fieldThemeData = DSFieldTheme.of(context);
    if (widget.type == DSFieldType.code) {
      return getCode(fieldThemeData);
    } else if (widget.type == DSFieldType.passwordRect ||
        widget.type == DSFieldType.passwordBorder) {
      return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return getPassword(fieldThemeData, constraints.maxWidth);
        },
      );
    }

    if (title != widget.title && widget.title!.isNotEmpty) {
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
      padding: EdgeInsets.symmetric(
          vertical: fieldThemeData.paddingVertical!,
          horizontal: fieldThemeData.paddingHorizontal!),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.leftWidget != null)
            widget.leftWidget!
          else if (widget.title!.isNotEmpty)
            Container(
              key: titleKey,
              margin: EdgeInsets.only(
                  top: widget.type == DSFieldType.area
                      ? fieldThemeData.areaPadding!
                      : 0),
              constraints: BoxConstraints(
                  minHeight: widget.type == DSFieldType.area
                      ? 0
                      : (widget.showMax! || widget.showError!)
                          ? math.max(titleHeight, fieldHeight)
                          : 0),
              width: fieldThemeData.titleWidth,
              child: Wrap(
                children: [
                  Text(
                    widget.title!,
                    style: TextStyle(
                        fontSize: fieldThemeData.titleSize,
                        color: fieldThemeData.titleColor),
                  )
                ],
              ),
            ),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(
                  left: widget.title!.isNotEmpty
                      ? fieldThemeData.paddingContent!
                      : 0),
              padding: EdgeInsets.all(widget.type == DSFieldType.area
                  ? fieldThemeData.areaPadding!
                  : 0),
              constraints: BoxConstraints(
                  minHeight:
                      (widget.showMax! || widget.showError!) ? titleHeight : 0),
              decoration: widget.type == DSFieldType.area
                  ? BoxDecoration(
                      color: fieldThemeData.areaColor,
                      borderRadius: BorderRadius.all(
                          Radius.circular(fieldThemeData.areaRadius ?? 0)),
                    )
                  : null,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          textAlign: widget.textAlign ?? TextAlign.start,
                          keyboardType:
                              widget.keyboarType ?? TextInputType.text,
                          focusNode: widget.focusNode,
                          controller: controller,
                          key: fieldKey,
                          maxLines: widget.type == DSFieldType.area
                              ? (widget.maxLine ?? 4)
                              : widget.maxLine,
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
                      if (widget.showError!) showError(fieldThemeData),
                      if (widget.showMax!) showMax(fieldThemeData)
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (widget.rightWidget != null) widget.rightWidget!
        ],
      ),
    );
  }

  Widget showError(DSFieldThemeData fieldThemeData) {
    String error = "";
    String max = "";
    if (controller.text.isEmpty &&
        widget.isRequired! &&
        widget.showError! &&
        entered) {
      error = "必填项不得为空";
    }
    if (controller.text.length > widget.maxLength! && widget.showError!) {
      max = "${widget.keyName ?? ""}${"最多可输入${widget.maxLength!}字"}";
    }

    Widget res = Container();
    if (error.isNotEmpty) {
      res = Container(
        child: Text(
          error,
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
            if (widget.title!.isEmpty && widget.showMax!)
              Icon(
                Icons.error_outline,
                color: fieldThemeData.errorColor,
                size: 12,
              ),
            if (widget.title!.isEmpty && widget.showMax!)
              const SizedBox(
                width: 4,
              ),
            Text(
              max,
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
    return widget.showMax!
        ? Text(
            "${controller.text.length}/${widget.maxLength}",
            style: TextStyle(
                color: (controller.text.length > widget.maxLength!)
                    ? fieldThemeData.lengthErrorColor
                    : fieldThemeData.lengthColor,
                fontSize: fieldThemeData.lengthSize),
          )
        : Container();
  }

  Widget getCode(DSFieldThemeData fieldThemeData) {
    controller.text = widget.value ?? "";
    return Container(
      padding: EdgeInsets.symmetric(
          vertical: fieldThemeData.paddingVertical!,
          horizontal: fieldThemeData.paddingHorizontal!),
      child: Row(
        children: [
          if (widget.title!.isNotEmpty)
            Container(
              width: fieldThemeData.titleWidth,
              margin: EdgeInsets.only(
                  right: widget.title!.isNotEmpty
                      ? fieldThemeData.paddingContent!
                      : 0),
              child: Wrap(
                children: [
                  Text(
                    widget.title!,
                    style: TextStyle(
                        fontSize: fieldThemeData.titleSize,
                        color: fieldThemeData.titleColor),
                  )
                ],
              ),
            ),
          Expanded(
            child: TextField(
              keyboardType: widget.keyboarType ?? TextInputType.text,
              focusNode: widget.focusNode,
              controller: controller,
              key: fieldKey,
              maxLines: widget.type == DSFieldType.area
                  ? (widget.maxLine ?? 4)
                  : widget.maxLine,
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
              },
            ),
          ),
          DSTouchable(
            onPress: () {
              if (count == 0) {
                if (widget.codeClick != null) {
                  if (widget.codeClick!()) {
                    count = 60;
                    countDown();
                  }
                }
              }
            },
            child: Text(
              count > 0 ? ("($count" + "s)后重新发送") : "获取验证码",
            ),
          )
        ],
      ),
    );
  }

  Widget getPassword(DSFieldThemeData fieldThemeData, double width) {
    List<Widget> inputList = [];
    List<String> value = (widget.value ?? "").split("");

    double cellWidth =
        (width - (widget.maxLength! - 1) * 10) / widget.maxLength!;

    cellWidth = cellWidth < fieldThemeData.passwordSize!
        ? cellWidth
        : fieldThemeData.passwordSize!;

    for (int i = 0; i < widget.maxLength!; i++) {
      controllerList[i].text = i < value.length ? value[i] : "";
      inputList.add(Container(
        width: cellWidth,
        //fieldThemeData.passwordSize,
        height: cellWidth,
        //fieldThemeData.passwordSize,
        margin: EdgeInsets.only(right: i == (widget.maxLength! - 1) ? 0 : 10),
        decoration: BoxDecoration(
            borderRadius: widget.type == DSFieldType.passwordRect
                ? BorderRadius.all(
                    Radius.circular(fieldThemeData.passwordRadius!))
                : null,
            color: widget.type == DSFieldType.passwordRect
                ? fieldThemeData.passwordColor
                : null,
            border: widget.type == DSFieldType.passwordRect
                ? null
                : Border(
                    bottom: BorderSide(
                        color: fieldThemeData.passwordBorderColor!,
                        width: fieldThemeData.passwordBorder!))),
        child: Center(
          child: TextField(
            keyboardType: widget.keyboarType,
            focusNode: focusList[i],
            controller: controllerList[i],
            obscureText: !widget.isRequired!,
            style: TextStyle(
                color: fieldThemeData.inputColor,
                fontSize: fieldThemeData.inputSize),
            textAlign: TextAlign.center,
            decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero),
            onChanged: (details) {
              if (details.length > 1) {
                List<String> tempList = details.split("");
                if (tempList == widget.maxLength) {
                  for (int j = 0;
                      j < math.min(tempList.length, controllerList.length);
                      j++) {
                    controllerList[j].text = tempList[j];
                  }
                } else {
                  for (int j = i;
                      j < math.min(tempList.length + i, widget.maxLength!);
                      j++) {
                    controllerList[j].text = tempList[j - i];
                  }
                  FocusScope.of(context).requestFocus(focusList[
                      math.min(i + tempList.length - 1, widget.maxLength!)]);
                }
              } else if (details.length == 1 && i != (widget.maxLength! - 1)) {
                FocusScope.of(context).requestFocus(focusList[i + 1]);
              } else if (details.isEmpty && i != 0) {
                FocusScope.of(context).requestFocus(focusList[i - 1]);
              }
              String res = "";
              for (final TextEditingController controller in controllerList) {
                res += controller.text;
              }
              if (widget.change != null) {
                widget.change!(res);
              }
            },
          ),
        ),
      ));
    }
    return Container(
      padding: EdgeInsets.symmetric(vertical: fieldThemeData.paddingVertical!),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: inputList,
      ),
    );
  }

  void countDown() {
    Future.delayed(const Duration(seconds: 1), () {
      count--;
      setState(() {});
      if (count != 0) {
        countDown();
      }
    });
  }
}
