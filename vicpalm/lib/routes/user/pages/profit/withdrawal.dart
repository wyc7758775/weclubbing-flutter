import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/bank_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';

/// 提现
@GetXRouteGetPage(name: UserPageKeys.withdrawal, binding: ProfitBinding)
// ignore: must_be_immutable
class Withdrawal extends GetView<ProfitController> {
  ///
  Withdrawal({Key? key}) : super(key: key);

  /// 银行卡控制器
  final bankCardController = Get.find<BankCardController>();

  ///
  late BuildContext context;

  /// 银行卡选项
  final selectIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    this.context = context;
    return PageWidget(
      titleLabel: "提现",
      backgroundColor: DSColors.white,
      appBarColor: DSColors.white,
      leadingColor: DSColors.black,
      titleStyle: TextStyle(color: DSColors.black),
      body: Container(
        decoration: BoxDecoration(
            border:
                Border(top: BorderSide(width: 6, color: DSColors.color_F8))),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSText(
              data: "提现至银行卡",
              style: TextStyle(color: DSColors.black3, fontSize: 14),
            ),
            DSTouchable(
              onPress: showCardPicker,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius:
                          const BorderRadius.all(Radius.circular(17.5)),
                      child: Image.network(
                        CardCommon.squareImage,
                        width: 35,
                        height: 35,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(
                      width: 15,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          DSText(
                            data: "广西农信(3484)",
                            style:
                                TextStyle(fontSize: 14, color: DSColors.black3),
                          ),
                          DSText(
                            data: "个人储户",
                            style:
                                TextStyle(fontSize: 12, color: DSColors.black9),
                          ),
                        ],
                      ),
                    ),
                    DSText(
                      data: "24小时内到账",
                      style: TextStyle(fontSize: 12, color: DSColors.black9),
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    Icon(
                      Icons.keyboard_arrow_right,
                      color: DSColors.black9,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                children: [
                  DSText(
                    data: "结算提现到账金额",
                    style: TextStyle(fontSize: 14, color: DSColors.black3),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.only(top: 15, bottom: 25),
              child: Row(
                children: [
                  Expanded(
                      child: DSText(
                    data: "￥49471.65",
                    style: TextStyle(
                      color: DSColors.black,
                      fontSize: 20,
                    ),
                  )),
                  Icon(
                    Icons.error_outline,
                    color: DSColors.primaryColor,
                    size: 15,
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  DSText(
                    data: "不可修改",
                    style:
                        TextStyle(color: DSColors.primaryColor, fontSize: 10),
                  ),
                ],
              ),
            ),
            DSText(
              data: "提现金额平台收取每笔1%+2元金额手续费，已扣除501.73元",
              style: TextStyle(color: DSColors.black9, fontSize: 10),
            ),
            DSTouchable(
              onPress: submit,
              child: Container(
                height: 40,
                margin: const EdgeInsets.only(top: 40),
                decoration: BoxDecoration(
                  color: DSColors.primaryColor,
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                ),
                child: Center(
                  child: DSText(
                    data: "提现",
                    style: TextStyle(fontSize: 14, color: DSColors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 选择提现银行卡
  void showCardPicker() {
    final Widget content = Container(
      height: 311 + MediaQuery.of(context).padding.bottom,
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      color: DSColors.white,
      child: Column(
        children: [
          Container(
            height: 250,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                        color: DSColors.black9,
                      ),
                    ),
                    DSText(
                      data: "选择银行卡",
                      style: TextStyle(color: DSColors.black3, fontSize: 12),
                    ),
                    Icon(
                      Icons.close,
                      size: 20,
                      color: DSColors.white,
                    ),
                  ],
                ),
                Expanded(
                  child: MediaQuery.removePadding(
                    removeTop: true,
                    removeBottom: true,
                    context: context,
                    child: Obx(() {
                      return ListView.builder(
                        itemCount: bankCardController.dataList.length,
                        itemBuilder: (BuildContext context, int index) {
                          final Widget item = DSTouchable(
                            onPress: () {
                              selectIndex(index);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border(
                                    bottom:
                                        BorderSide(color: DSColors.color_EE)),
                              ),
                              height: 45,
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(17.5)),
                                    child: Image.network(
                                      CardCommon.squareImage,
                                      width: 35,
                                      height: 35,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 12,
                                  ),
                                  Expanded(
                                    child: DSText(
                                      data: "广西农信(3484)",
                                      style: TextStyle(
                                          color: DSColors.black3, fontSize: 14),
                                    ),
                                  ),
                                  Obx(() {
                                    return Icon(
                                      Icons.check_circle_outline,
                                      size: 20,
                                      color: index == selectIndex.value
                                          ? DSColors.primaryColor
                                          : DSColors.black9,
                                    );
                                  }),
                                ],
                              ),
                            ),
                          );
                          return Column(
                            children: [
                              item,
                              if (index ==
                                  bankCardController.dataList.length - 1)
                                DSTouchable(
                                    onPress: () {
                                      Get.toNamed<dynamic>(
                                          UserPageKeys.editBankCard);
                                    },
                                    child: Container(
                                      height: 45,
                                      decoration: BoxDecoration(
                                        border: Border(
                                            bottom: BorderSide(
                                                color: DSColors.color_EE)),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.add_circle,
                                            size: 30,
                                            color: DSColors.primaryColor,
                                          ),
                                          const SizedBox(
                                            width: 12,
                                          ),
                                          Expanded(
                                            child: DSText(
                                              data: "添加银行卡",
                                              style: TextStyle(
                                                  color: DSColors.black9,
                                                  fontSize: 12),
                                            ),
                                          ),
                                          Icon(
                                            Icons.keyboard_arrow_right,
                                            size: 20,
                                            color: DSColors.black9,
                                          ),
                                        ],
                                      ),
                                    ))
                            ],
                          );
                        },
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(UserPageKeys.bankCardList);
            },
            child: Container(
              height: 61,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border(
                    top: BorderSide(width: 10, color: DSColors.color_F5),
                    bottom: BorderSide(color: DSColors.color_EE)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DSText(
                    data: "管理我的银行卡",
                    style: TextStyle(color: DSColors.black, fontSize: 18),
                  ),
                  Icon(
                    Icons.keyboard_arrow_right,
                    size: 20,
                    color: DSColors.black9,
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );

    showModalBottomSheet<dynamic>(
      context: context,
      builder: (BuildContext context) {
        return content;
      },
    );
  }

  /// 提交
  void submit() {
    Get.toNamed<dynamic>(UserPageKeys.withdrawalResult);
  }
}
