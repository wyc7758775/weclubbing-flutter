import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/payment_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 重置支付密码
@GetXRouteGetPage(
    name: UserPageKeys.resetPaymentPassword, binding: ProfitBinding)
// ignore: must_be_immutable
class ResetPaymentPassword extends GetView<PaymentPasswordController> {
  ///
  ResetPaymentPassword({Key? key}) : super(key: key);

  /// 手机号
  String phone = "";

  /// 验证码
  String? code;

  /// 密码
  String? password;

  /// 确认
  String? confirm;

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "重置支付密码",
        backgroundColor: DSColors.white,
        body: Column(
          children: [
            const SizedBox(
              height: 25,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              height: 45,
              child: Row(
                children: [
                  DSText(
                    data: "认证手机号",
                    style: TextStyle(fontSize: 14, color: DSColors.black),
                  ),
                  const SizedBox(
                    width: 14,
                  ),
                  DSText(
                    data: "13*******333",
                    style: TextStyle(color: DSColors.black, fontSize: 14),
                  ),
                ],
              ),
            ),
            Container(
              height: 45,
              padding: const EdgeInsets.only(left: 12, right: 20),
              child: DSField.code(
                title: "验证码",
                hint: "请输入验证码",
                change: (value) {
                  code = value;
                },
                codeClick: sendCode,
              ),
            ),
            Container(
              height: 45,
              padding: const EdgeInsets.only(left: 12, right: 20),
              child: DSField.input(
                title: "支付密码",
                hint: "请输入支付密码(6位)",
                keyboarType: TextInputType.visiblePassword,
                change: (value) => password = value,
              ),
            ),
            Container(
              height: 45,
              padding: const EdgeInsets.only(left: 12, right: 20),
              child: DSField.input(
                title: "确认密码",
                hint: "请输入确认密码",
                change: (value) => confirm = value,
              ),
            ),
            const SizedBox(height: 20),
            DSTouchable(
                onPress: submit,
                child: Container(
                  height: 40,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                    color: DSColors.primaryColor,
                  ),
                  child: Center(
                    child: DSText(
                      data: "重置密码",
                      style: TextStyle(color: DSColors.white, fontSize: 16),
                    ),
                  ),
                ))
          ],
        ));
  }

  /// 发送验证码
  bool sendCode() {
    controller.sendCode("phone");
    return true;
  }

  /// 重置密码
  void submit() {
    if ((code ?? "").isEmpty) {
      DSToast.show(text: "请输入验证码");
      return;
    } else if ((password ?? "").isEmpty) {
      DSToast.show(text: "请输入密码");
      return;
    } else if ((confirm ?? "").isEmpty) {
      DSToast.show(text: "请确认密码");
      return;
    }
    controller.resetPassword(phone, code!, password!);
  }
}
