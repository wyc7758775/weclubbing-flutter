import 'dart:math' as math;

import 'package:flutter/material.dart';

/// 输入框类型
enum PasswordVerificationType {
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
class PasswordVerification extends StatefulWidget {
  ///
  const PasswordVerification({
    Key? key,
    this.value,
    this.codeClick,
    this.change,
    this.type = PasswordVerificationType.passwordRect,
    this.isBorder,
    this.showPassword,
    this.maxLength = 6,
  }) : super(key: key);

  /// 密码/验证码长度
  final int? maxLength;

  /// 文本框类型
  final PasswordVerificationType type;

  /// 值
  final String? value;

  /// 文字改变
  final Function(String text)? change;

  /// 验证码点击按钮回调
  final CodeClick? codeClick;

  /// 是否显示密码
  final bool? showPassword;

  /// 是否有边框
  final bool? isBorder;

  @override
  _PasswordVerificationState createState() => _PasswordVerificationState();
}

class _PasswordVerificationState extends State<PasswordVerification> {
  List<TextEditingController> controllerList = [];

  List<FocusNode> focusList = [];

  @override
  void initState() {
    super.initState();

    for (int i = 0; i < widget.maxLength!; i++) {
      controllerList.add(TextEditingController());
      focusList.add(FocusNode());
    }

    Future.delayed(const Duration(milliseconds: 100), () {
      FocusScope.of(context).requestFocus(focusList[0]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return getPassword(constraints);
      },
    );
  }

  Widget getPassword(BoxConstraints constraints) {
    double width = constraints.maxWidth;
    List<Widget> inputList = [];
    List<String> value = (widget.value ?? "").split("");

    double cellWidth =
        (width - (widget.maxLength! - 1) * 10) / widget.maxLength!;

    cellWidth = math.min(cellWidth, constraints.maxHeight);

    for (int i = 0; i < widget.maxLength!; i++) {
      controllerList[i].text = i < value.length ? value[i] : "";
      inputList.add(Container(
        width: cellWidth, //fieldThemeData.passwordSize,
        height: cellWidth, //fieldThemeData.passwordSize,
        decoration: BoxDecoration(
            borderRadius: widget.type == PasswordVerificationType.passwordRect
                ? const BorderRadius.all(Radius.circular(4))
                : null,
            color: widget.type == PasswordVerificationType.passwordRect
                ? const Color(0xfff8f8f8)
                : null,
            border: widget.type == PasswordVerificationType.passwordRect
                ? null
                : const Border(
                    bottom: BorderSide(color: Color(0xffdddddd), width: 0.5))),
        child: Center(
          child: TextField(
            keyboardType: TextInputType.number,
            focusNode: focusList[i],
            controller: controllerList[i],
            textAlign: TextAlign.center,
            obscureText: (widget.showPassword ?? false),
            decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero),
            onChanged: (details) {
              if (details.length > 1) {
                List<String> tempList = details.split("");
                if (tempList.length == widget.maxLength) {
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
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Wrap(
        spacing: 10,
        children: inputList,
      ),
    );
  }
}
