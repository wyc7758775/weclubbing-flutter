import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/widgets/field/field.dart';

/// 支付密码弹窗
class PaymentPassword {
  ///
  static void show({required String message, required Function result}) {
    final BuildContext context = Get.context!;
    final res = DSTouchable(
      onPress: () {
        result(false);
        Navigator.pop(context);
      },
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            Container(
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
                  DSField.password(
                    maxLength: 6,
                    change: (value) {
                      // confirmPassword(value);

                      // result(false);
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  DSTouchable(
                    onPress: () {
                      Get.toNamed<dynamic>(UserPageKeys.resetPaymentPassword);
                    },
                    child: DSText(
                      data: "忘记密码",
                      style: TextStyle(fontSize: 10, color: DSColors.black9),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );

    showMaterialModalBottomSheet<dynamic>(
        context: context,
        backgroundColor: DSColors.black.withOpacity(0.3),
        builder: (BuildContext context) {
          return res;
        });
  }
}
