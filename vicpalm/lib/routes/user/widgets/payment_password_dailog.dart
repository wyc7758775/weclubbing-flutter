import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/bank_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/password_verification.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 支付密码弹窗
class PaymentPassword {
  ///
  static void show(
      {required String message,
      required Function(bool value, String pin) result}) {
    final BuildContext context = Get.context!;
    final res = PaymentPasswordView(
      message: message,
      callBack: result,
    );

    Get.dialog<dynamic>(SizedBox(
      height: MediaQuery.of(context).size.height,
      child: res,
    ));
  }
}

/// 支付密码弹窗UI
// ignore: must_be_immutable
class PaymentPasswordView extends GetView<BankCardController> {
  ///
  PaymentPasswordView(
      {Key? key, this.message, this.view, required this.callBack})
      : super(key: key);

  /// 显示标题
  final String? message;

  /// 显示组件
  final Widget? view;

  /// 验证回调
  final Function(bool value, String pin) callBack;

  /// 密码
  String password = "";

  ///
  late BuildContext context;

  /// 焦点
  final focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    this.context = context;
    Future.delayed(const Duration(milliseconds: 100), () {
      FocusScope.of(context).requestFocus(focusNode);
    });
    return DSTouchable(
      onPress: () {
        Get.back<dynamic>();
      },
      child: Column(
        children: [
          DSTouchable(
            onPress: () {},
            child: Container(
              height: 260,
              margin: EdgeInsets.only(
                  left: 24,
                  right: 24,
                  top: kToolbarHeight + MediaQuery.of(context).padding.top),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                  color: DSColors.white),
              child: Column(
                children: [
                  Row(
                    children: [
                      DSTouchable(
                          onPress: () {
                            Navigator.pop(context);
                          },
                          child: Icon(
                            Icons.close,
                            size: 20,
                            color: DSColors.black3,
                          )),
                      const SizedBox(width: 8),
                      DSText(
                        data: "输入支付密码",
                        style: TextStyle(fontSize: 12, color: DSColors.black3),
                      ),
                      const SizedBox(width: 20, height: 20),
                    ],
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  view ??
                      DSText(
                        data: message,
                        style: TextStyle(fontSize: 16, color: DSColors.black),
                      ),
                  const SizedBox(
                    height: 25,
                  ),
                  DSText(
                    data: "请输入支付密码验证身份",
                    style: TextStyle(fontSize: 12, color: DSColors.black),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  PinPut(
                    withCursor: true,
                    focusNode: focusNode,
                    fieldsCount: 6,
                    textStyle: TextStyle(color: DSColors.black3),
                    followingFieldDecoration: BoxDecoration(
                      border: Border.all(color: DSColors.black3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    selectedFieldDecoration: BoxDecoration(
                      border: Border.all(color: DSColors.black3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    submittedFieldDecoration: BoxDecoration(
                      border: Border.all(color: DSColors.black3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    keyboardType: TextInputType.visiblePassword,
                    onChanged: (value) {
                      password = value;
                      if (password.length == 6) {
                        checkPassword();
                      }
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  DSTouchable(
                    onPress: toReset,
                    child: DSText(
                      data: "忘记密码",
                      style: TextStyle(fontSize: 10, color: DSColors.black9),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 验证密码
  void checkPassword() {
    controller.checkPassword(password).then((value) {
      callBack(value, password);
      Navigator.pop(context);
    });
  }

  /// 跳转重置
  void toReset() {
    Get.toNamed<dynamic>(UserPageKeys.resetPaymentPassword);
  }
}

class MText {
  /// 文字
  late String text;

  Color? _color;

  FontWeight? _weight;

  double? _size;

  TextBaseline? _textBaseline;

  Color? _backGroundColor;

  double? _lineHeight;

  int? _maxLine;

  TextOverflow? _overflow;

  late BuildContext context;

  ///
  MText(this.context, this.text);

  /// 颜色
  MText color(Color color) {
    _color = color;
    return this;
  }

  /// 粗细
  MText weight(int weight) {
    _weight = FontWeight.values[weight ~/ 100];
    return this;
  }

  /// 粗体
  MText bold() {
    _weight = FontWeight.bold;
    return this;
  }

  /// 文字大小
  MText size(double size) {
    _size = size;
    return this;
  }

  /// 基准线
  MText textBaseline(TextBaseline textBaseline) {
    _textBaseline = textBaseline;
    return this;
  }

  /// 背景颜色
  MText backGroundColor(Color color) {
    _backGroundColor = color;
    return this;
  }

  /// 行高
  MText lineHeight(double lineHeight) {
    _lineHeight = lineHeight;
    return this;
  }

  /// 最大行
  MText maxLine(int maxLine) {
    _maxLine = maxLine;
    return this;
  }

  /// 溢出
  MText overflow(TextOverflow overflow) {
    _overflow = overflow;
    return this;
  }

  /// 构建
  Widget build() {
    final style = TextStyle(
        color: _color,
        fontSize: _size,
        fontWeight: _weight,
        height: _lineHeight,
        backgroundColor: _backGroundColor,
        textBaseline: _textBaseline);
    return Text(
      text,
      style: style,
      maxLines: _maxLine,
      overflow: _overflow,
    );
  }
}
