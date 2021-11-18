import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/bank_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/password_verification.dart';
import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/widgets/field/field.dart';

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
    showMaterialModalBottomSheet<dynamic>(
        context: context,
        backgroundColor: DSColors.black.withOpacity(0.3),
        builder: (BuildContext context) {
          return res;
        });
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

  @override
  Widget build(BuildContext context) {
    this.context = context;
    return DSTouchable(
      onPress: () {
        // result(false);
        Navigator.pop(context);
      },
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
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
                          style:
                              TextStyle(fontSize: 12, color: DSColors.black3),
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
                    PasswordVerification(
                      maxLength: 6,
                      showPassword: true,
                      value: password,
                      change: (value) {
                        password = value;
                        if (password.length == 6) {
                          checkPassword();
                        }
                      },
                    ),
                    /*
                    DSField.password(
                      maxLength: 6,
                      value: password,
                      showPassword: false,
                      change: (value) {
                        password = value;
                        if (password.length == 6) {
                          checkPassword();
                        }
                      },
                    ),
                    */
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
