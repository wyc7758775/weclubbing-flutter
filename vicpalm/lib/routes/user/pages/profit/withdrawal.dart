import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/bank_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bankcard_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/user_pay_all_sum.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/payment_password_dailog.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 提现
@GetXRouteGetPage(name: UserPageKeys.withdrawal, binding: ProfitBinding)
class Withdrawal extends StatefulWidget {
  ///
  const Withdrawal({Key? key}) : super(key: key);

  @override
  _WithdrawalState createState() => _WithdrawalState();
}

class _WithdrawalState extends State<Withdrawal> {
  /// 收益控制器
  final controller = Get.find<ProfitController>();

  /// 银行卡控制器
  final bankCardController = Get.find<BankCardController>();

  /// 推广收益控制器
  final promoteController = Get.find<PromoteController>();

  /// 提现金额
  final sum = UserPayAllSum().obs;

  /// 银行卡选中
  final selectIndex = RxInt(-1);

  final chooseBankCard = BankcardEntity().obs;

  /// 银行卡列表
  final dataList = <BankcardEntity>[].obs;

  /// user用户提现，merchant企业提现
  final String? type = Get.arguments == null ? null : Get.arguments as String;

  // @override
  // void initState() {
  //   super.initState();
  //
  //   Future.delayed(Duration.zero, () {
  //     getData();
  //   });
  // }

  ///
  Future<void> getData() async {
    final value = await controller.getUserPayAllSumForSettlement(mode: type);
    sum(value);

    /// 如果是企业，调用企业银行卡，如果是用户，调银行卡列表可选
    if (type == "merchant") {
      await promoteController.getMerchantBankCards();
      final map = {
        "id": promoteController.merchantBankCard.id,
        "bank": promoteController.merchantBankCard.bank,
        "bankCard": promoteController.merchantBankCard.bankCard
      };
      chooseBankCard(BankcardEntity().fromJson(map));
    } else {
      await bankCardController.getBankCard();

      if (bankCardController.dataList.isEmpty) {
        showAlert();
        return;
      }

      for (int i = 0; i < bankCardController.dataList.length; i++) {
        if (bankCardController.dataList[i].isDefault == 1) {
          chooseBankCard(bankCardController.dataList[i]);
          selectIndex(i);
          break;
        }
      }
      if (chooseBankCard.value.id == null &&
          bankCardController.dataList.isNotEmpty) {
        chooseBankCard(bankCardController.dataList[0]);
        selectIndex(0);
      }
    }

    checkUserState();
  }

  /// 再次判断身份审核状态
  void checkUserState() {
    controller.getUserIDState().then((value) {
      var total = 0;
      if (sum.value.packageAmount != null) {
        final as = sum.value.packageAmount!;
        final sa = sum.value.serviceAmount ?? 0;
        total = as - sa;
        if (sum.value.taxAmount != null) {
          total -= sum.value.taxAmount!;
        }
      }

      if (total > 1000 && controller.userIdState.value.status != 2) {
        if (controller.userIdState.value.status == 1) {
          DSDialog.show(
              titleText: "提示",
              messageText: "您的提现金额已经超过1000元，请先等待身份认证审核。",
              confirmText: "确认");
        } else {
          DSDialog.show(
              titleText: "提示",
              messageText: "您的提现金额已经超过1000元，请先进行身份认证。",
              confirmText: "确认",
              onConfirm: () {
                Get.toNamed<dynamic>(UserPageKeys.identityAuthentication)!
                    .then((dynamic value) {});
              });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "提现",
      body: DSLoader(
        request: () async {
          await getData();
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return Container(
            decoration: BoxDecoration(
                border: Border(
                    top: BorderSide(width: 6, color: DSColors.color_F8))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                if (type == "merchant")
                  Container(
                    height: 45,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                        border: Border(
                      bottom: BorderSide(width: 8, color: DSColors.color_F8),
                    )),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DSText(
                          data: "提现方式",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 14),
                        ),
                        DSText(
                            data: "对公转账",
                            style:
                                TextStyle(color: DSColors.black3, fontSize: 12))
                      ],
                    ),
                  ),
                Container(
                  color: DSColors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text(
                          "提现至银行卡",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 14),
                        ),
                      ),
                      Obx(() {
                        if (chooseBankCard.value.id == null) {
                          return DSTouchable(
                              onPress: () async {
                                await Get.toNamed<dynamic>(
                                    UserPageKeys.editBankCard);
                                getData();
                              },
                              child: SizedBox(
                                height: 40,
                                child: Row(
                                  children: [
                                    DSText(
                                      data: "未获取到银行卡，点添加银行卡号后进行提现",
                                      style: TextStyle(
                                          fontSize: 12, color: DSColors.black3),
                                    )
                                  ],
                                ),
                              ));
                        } else {
                          return DSTouchable(
                            onPress: showCardPicker,
                            child: Container(
                              padding: const EdgeInsets.only(
                                  top: 20, bottom: 20, left: 15, right: 3),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                          width: 0.5,
                                          color: DSColors.borderColor))),
                              child: Obx(() {
                                String codeNo = "";
                                if (chooseBankCard.value.bankCard != null &&
                                    chooseBankCard.value.bankCard!.length > 4) {
                                  codeNo = chooseBankCard.value.bankCard!
                                      .substring(
                                          chooseBankCard
                                                  .value.bankCard!.length -
                                              4,
                                          chooseBankCard
                                              .value.bankCard!.length);
                                }
                                final String card =
                                    "${chooseBankCard.value.bank}($codeNo)";
                                final bank = chooseBankCard.value.bank ?? "";
                                return Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(17.5)),
                                      child: Image.asset(
                                        getBankLogo(bank),
                                        width: 35,
                                        height: 35,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(width: 13),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            card,
                                            style: TextStyle(
                                                fontSize: 17,
                                                color: DSColors.black3),
                                          ),
                                          Text(
                                            type == "user" ? "个人储户" : "对公账户",
                                            style: TextStyle(
                                                fontSize: 14,
                                                color: DSColors.black6),
                                          ),
                                        ],
                                      ),
                                    ),
                                    DSText(
                                      data: "24小时内到账",
                                      style: TextStyle(
                                          fontSize: 14, color: DSColors.black6),
                                    ),
                                    const SizedBox(width: 3),
                                    Icon(
                                      Icons.keyboard_arrow_right,
                                      color: DSColors.black9,
                                      size: 20,
                                    ),
                                    // const SizedBox(width: 3)
                                  ],
                                );
                              }),
                            ),
                          );
                        }
                      }),
                      Container(
                        padding: const EdgeInsets.only(top: 16, left: 15),
                        child: Row(
                          children: [
                            DSText(
                              data: "结算提现到账金额",
                              style: TextStyle(
                                  fontSize: 14, color: DSColors.black3),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.only(
                            top: 8, bottom: 16, left: 15, right: 13),
                        child: Row(
                          children: [
                            Expanded(child: Obx(() {
                              return Text(
                                "￥${getTotalAmount()}",
                                style: TextStyle(
                                  color: DSColors.black3,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 23,
                                ),
                              );
                            })),
                            Icon(
                              Icons.error_outline,
                              color: DSColors.primaryColor,
                              size: 15,
                            ),
                            const SizedBox(
                              width: 3,
                            ),
                            Text(
                              "不可修改",
                              style: TextStyle(
                                  color: DSColors.primaryColor, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                      Obx(() {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            "提现金额平台收取每笔1%+2元金额手续费，已扣除${Util.getPriceInFen2yuan((sum.value.serviceAmount ?? 0).toString())}",
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 13),
                          ),
                        );
                      }),
                      Obx(() {
                        if ((sum.value.taxAmount ?? 0) > 0) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 16),
                            child: Text(
                                "扣除税费金额：${Util.getPriceInFen2yuan(sum.value.taxAmount.toString())}",
                                style: TextStyle(
                                    color: DSColors.black9, fontSize: 10)),
                          );
                        } else {
                          return Container();
                        }
                      }),
                    ],
                  ),
                ),
                DSTouchable(
                  onPress: submit,
                  child: Container(
                    height: 40,
                    margin: const EdgeInsets.only(top: 24, left: 12, right: 12),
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
          );
        },
      ),
    );
  }

  /// 计算提现金额
  String getTotalAmount() {
    var total = 0;
    if (sum.value.packageAmount != null) {
      final as = sum.value.packageAmount!;
      final sa = sum.value.serviceAmount ?? 0;
      total = as - sa;
      if (sum.value.taxAmount != null) {
        total -= sum.value.taxAmount!;
      }
    }
    return Util.getPriceInFen2yuan(total.toString());
  }

  /// 选择提现银行卡
  void showCardPicker() {
    if (type == "merchant") {
      /// 对公不能点击
      return;
    }
    bankCardController.getBankCard().then((value) {
      final Widget content = Container(
        constraints: BoxConstraints(
          maxHeight: 320 + MediaQueryData.fromWindow(window).padding.bottom,
        ),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
          color: DSColors.white,
        ),
        padding: EdgeInsets.only(
            bottom: MediaQueryData.fromWindow(window).padding.bottom == 0
                ? 12
                : MediaQueryData.fromWindow(window).padding.bottom),
        child: Column(
          children: [
            Container(
              height: 50,
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.borderColor)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(
                    width: 12,
                  ),
                  DSTouchable(
                      child: Text(
                    "取消",
                    style: TextStyle(fontSize: 15, color: DSColors.white),
                  )),
                  Text(
                    "选择银行卡",
                    style: TextStyle(color: DSColors.black3, fontSize: 15),
                  ),
                  DSTouchable(
                      child: Text(
                    "取消",
                    style: TextStyle(fontSize: 15, color: DSColors.black9),
                  )),
                  const SizedBox(
                    width: 12,
                  )
                ],
              ),
            ),
            Flexible(
              child: MediaQuery.removePadding(
                removeTop: true,
                removeBottom: true,
                context: context,
                child: Obx(() {
                  return ListView.builder(
                    itemCount: bankCardController.dataList.length,
                    itemBuilder: (BuildContext context, int index) {
                      final BankcardEntity entity =
                          bankCardController.dataList[index];
                      String codeNo = "";
                      if (entity.bankCard != null) {
                        final int count = entity.bankCard!.length % 4;
                        codeNo = entity.bankCard!.substring(
                            entity.bankCard!.length - count,
                            entity.bankCard!.length);
                      }
                      final String card = "${entity.bank}($codeNo)";

                      bool isCheck = index == selectIndex.value;
                      if (selectIndex.value < 0) {
                        if (bankCardController.defaultCard.bankCard ==
                            entity.bankCard) {
                          isCheck = true;
                        }
                      }

                      final Widget item = DSTouchable(
                        onPress: () {
                          selectIndex(index);
                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 9),
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(
                                    width: 0.5, color: DSColors.borderColor)),
                          ),
                          height: 50,
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(17.5)),
                                child: Image.asset(
                                  getBankLogo(entity.bank ?? ""),
                                  width: 22,
                                  height: 22,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(
                                width: 12,
                              ),
                              Expanded(
                                child: Text(
                                  card,
                                  style: TextStyle(
                                      color: DSColors.black3, fontSize: 15),
                                ),
                              ),
                              Icon(
                                Icons.check_circle_outline,
                                size: 20,
                                color: isCheck
                                    ? DSColors.primaryColor
                                    : DSColors.black9,
                              ),
                            ],
                          ),
                        ),
                      );
                      return item;
                    },
                  );
                }),
              ),
            ),
            Container(height: 12, color: DSColors.color_F8),
            DSTouchable(
              onPress: () {
                Get.toNamed<dynamic>(UserPageKeys.bankCardList);
              },
              child: Container(
                height: 50,
                padding: const EdgeInsets.only(left: 24, right: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Image.asset(
                        "assets/images/my_profit/icon_my_profit_card_manager.png",
                        width: 22,
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Text(
                      "管理我的银行卡",
                      style: TextStyle(color: DSColors.black, fontSize: 16),
                    ),
                    Expanded(child: Container()),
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
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return content;
        },
      );
    });
  }

  /// 获取银行卡图片
  String getBankLogo(String key) {
    /// 银行卡图片
    final bankCardImage = <String, List<String>>{
      "default": [
        "assets/images/wallet/bankCard/defaults.png",
        "assets/images/wallet/bankCard/icon/default.png"
      ],
      '华夏银行': [
        "assets/images/wallet/bankCard/HXYHs.png",
        "assets/images/wallet/bankCard/icon/HXYH.png"
      ],
      '交通银行': [
        "assets/images/wallet/bankCard/JTYHs.png",
        "assets/images/wallet/bankCard/icon/JTYH.png"
      ],
      '上海浦东发展银行': [
        "assets/images/wallet/bankCard/SHPDFZYHs.png",
        "assets/images/wallet/bankCard/icon/SHPDFZYH.png"
      ],
      '兴业银行': [
        "assets/images/wallet/bankCard/XYYHs.png",
        "assets/images/wallet/bankCard/icon/XYYH.png"
      ],
      '中国工商银行': [
        "assets/images/wallet/bankCard/ZGGSYHs.png",
        "assets/images/wallet/bankCard/icon/ZGGSYH.png"
      ],
      '中国建设银行': [
        "assets/images/wallet/bankCard/ZGJSYHs.png",
        "assets/images/wallet/bankCard/icon/ZGJSYH.png"
      ],
      '中国民生银行': [
        "assets/images/wallet/bankCard/ZGMSYHs.png",
        "assets/images/wallet/bankCard/icon/ZGMSYH.png"
      ],
      '中国农业银行': [
        "assets/images/wallet/bankCard/ZGNYYHs.png",
        "assets/images/wallet/bankCard/icon/ZGNYYH.png"
      ],
      '中国银行': [
        "assets/images/wallet/bankCard/ZGYHs.png",
        "assets/images/wallet/bankCard/icon/ZGYH.png"
      ],
      '招商银行': [
        "assets/images/wallet/bankCard/ZSYHs.png",
        "assets/images/wallet/bankCard/icon/ZSYH.png"
      ],
      '中信银行': [
        "assets/images/wallet/bankCard/ZXYHs.png",
        "assets/images/wallet/bankCard/icon/ZXYH.png"
      ],
    };
    return bankCardImage[key]?[1] ?? bankCardImage["default"]![1];
  }

  void showAlert() {
    DSDialog.show(
        titleText: "提示",
        messageText: "您还未绑定银行卡，请添加要提现的银行卡",
        confirmText: "前往添加",
        onConfirm: () async {
          Navigator.pop(context);
          await Get.toNamed<dynamic>(UserPageKeys.editBankCard);
          getData();
        });
  }

  /// 提交
  void submit() {
    if ((chooseBankCard.value.bankCard ?? "").isNotEmpty) {
      PaymentPassword.show(
          message: "message",
          result: (value, pin) {
            controller
                .withdrawalSubmit(cardId: chooseBankCard.value.id!, mode: type)
                .then((value) {
              if (value) {
                Get.toNamed<dynamic>(UserPageKeys.withdrawalResult);
              }
            });
          });
    } else {
      DSToast.show(text: "您还未绑定银行卡，请添加要提现的银行卡");
    }
  }
}
