import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/bank_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/payment_password_dailog.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';

import 'bank_card_list.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 银行卡详情
@GetXRouteGetPage(name: UserPageKeys.bankCardDetails, binding: ProfitBinding)
class BankCardDetails extends GetView<BankCardController> {
  ///
  const BankCardDetails({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "我的银行卡",
      body: Column(
        children: [
          Obx(() {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              child: BankCardItem(
                item: controller.bankCard,
              ),
            );
          }),
          const SizedBox(
            height: 20,
          ),
          DSTouchable(
            onPress: toCardEdit,
            child: Container(
              height: 45,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: DSColors.color_EE))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DSText(
                    data: "修改持卡信息",
                    style: TextStyle(color: DSColors.black, fontSize: 14),
                  ),
                  Icon(
                    Icons.keyboard_arrow_right,
                    size: 20,
                    color: DSColors.color_D8,
                  ),
                ],
              ),
            ),
          ),
          DSTouchable(
            onPress: unBind,
            child: Container(
              height: 45,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: DSColors.color_EE))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DSText(
                    data: "解除绑定",
                    style: TextStyle(color: DSColors.red, fontSize: 14),
                  ),
                  Icon(
                    Icons.keyboard_arrow_right,
                    size: 20,
                    color: DSColors.color_D8,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 修改持卡信息
  void toCardEdit() {
    Get.toNamed<dynamic>(UserPageKeys.editBankCard,
        arguments: controller.bankCard.id);
  }

  /// 解除绑定
  void unBind() {
    DSDialog.show(
        titleText: "提示",
        messageText: "是否解除绑定改银行卡",
        onConfirm: () {
          showPassWord();
        });
  }

  /// 弹出密码输入
  void showPassWord() {
    PaymentPassword.show(
        message: "解绑银行卡",
        result: (bool result, String pin) {
          controller.unBindBankCard().then((value) {
            if (value) {
              DSToast.show(text: "操作成功");
              Get.back<dynamic>(result: true);
            }
          });
        });
  }
}
