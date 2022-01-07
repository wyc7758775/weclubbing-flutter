import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/recharge_page_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/choose_coupon_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/recharge_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/widgets/show_money.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/third_party_pay_popups.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/recharge_page_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';

///  预充值
@GetXRouteGetPage(
    name: MemberCardManagerKeys.rechargePage, binding: RechargePageBinding)
class RechargePage extends StatelessWidget {
  ///  构造
  RechargePage({Key? key}) : super(key: key);

  ///  控制器
  final controller = Get.find<RechargeController>();

  ///  选券控制器
  final chooseController = Get.find<ChooseCouponController>();

  ///  金额选择
  final moneyList = [50, 100, 200, 500, 1000, 2000];

  ///  选中金额下标
  final _moneyIndex = 0.obs;

  ///  选中金额下标
  int get moneyIndex => _moneyIndex.value;
  set moneyIndex(int value) {
    _moneyIndex(value);
  }

  ///  输入控制器
  final inputController = TextEditingController();

  ///  焦点
  final commentFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    ///  获得焦点时取消选中
    commentFocus.addListener(() {
      if (commentFocus.hasFocus) {
        moneyIndex = -1;
        _res;
      }
    });

    return PageWidget(
      showAppBar: false,
      // bottomNavigationBar: submit(),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // 撑开遮罩层
            Container(height: MediaQuery.of(context).size.height),
            // 背景
            DSImage.asset("assets/images/membercard/bg_blue@3x.png"),
            // 最上层
            peak(),
            //  提交按钮
            Positioned(
              bottom: 35,
              child: submit(),
            )
          ],
        ),
      ),
    );
  }

  ///  最上层
  Widget peak() {
    return Column(
      children: [
        bar(),
        balance(),
        moneyInput(),
        getTicket(),
        payWay(),
      ],
    );
  }

  ///  appbar 头部
  Widget bar() {
    return Container(
      margin: const EdgeInsets.only(top: 44),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          DSTouchable(
            onPress: () {
              Get.back<dynamic>();
            },
            child: Container(
              margin: const EdgeInsets.only(left: 12),
              child: Icon(
                WBIcons.icon_back_fill,
                color: DSColors.white,
                size: 16,
              ),
            ),
          ),
          Text(
            "预充值",
            style: Get.context!.t18.color_white(Get.context!),
          ),
          DSTouchable(
            onPress: _showHint,
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              child: Icon(
                WBIcons.icon_circle_illustrate_outline,
                color: DSColors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  ///  balance 金额显示区域
  Widget balance() {
    return Container(
        margin: const EdgeInsets.only(top: 35),
        child: Obx(() => ShowMoney(
            countMoney: "${(controller.countMoney) / 100}",
            balance: "${(controller.balance) / 100}")));
  }

  ///  选择、输入金额区域
  Widget moneyInput() {
    return Container(
      width: MediaQuery.of(Get.context!).size.width - 32,
      margin: const EdgeInsets.fromLTRB(16, 28, 16, 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: DSColors.white, borderRadius: BorderRadius.circular(12)),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        children: listWidget(),
      ),
    );
  }

  /// 金额列表和输入框
  List<Widget> listWidget() {
    var list = moneyList
        .asMap()
        .keys
        .map((e) => DSTouchable(
            onPress: () {
              moneyIndex = e;
              commentFocus.unfocus();
              //刷新优惠券
              _res;
            },
            child: Obx(() => Container(
                  width: 98,
                  height: 56,
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                      color: moneyIndex == e
                          ? const Color.fromARGB(25, 46, 109, 255)
                          : DSColors.white,
                      border: Border.all(
                          color: moneyIndex == e
                              ? DSColors.main_color_blue
                              : DSColors.borderColor),
                      borderRadius: BorderRadius.circular(8)),
                  child: Text(
                    "${moneyList[e]}元",
                    style: Get.context!.t16.fw600.copyWith(
                        color: moneyIndex == e
                            ? DSColors.main_color_blue
                            : DSColors.black),
                  ),
                ))))
        .toList();
    list.add(DSTouchable(
        onPress: () {
          FocusScope.of(Get.context!).requestFocus(commentFocus); // 获取焦点
        },
        child: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: DSColors.borderColor)),
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(left: 8),
                  child: Text(
                    "自定义金额",
                    style: Get.context!.t14.color_27292b(Get.context!),
                  ),
                ),
                Expanded(
                  child: TextField(
                    focusNode: commentFocus,
                    textAlign: TextAlign.right,
                    controller: inputController,
                    maxLength: 6,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    style: Get.context!.t16.color_2e6dff(Get.context!).fw600,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      counterText: "",
                    ),
                    onSubmitted: (String val) {
                      print(val);
                    },
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 4, right: 8),
                  child: Text(
                    "元",
                    style: Get.context!.t14.color_27292b(Get.context!),
                  ),
                ),
              ],
            ))));
    return list;
  }

  ///  选券/我的券
  Widget getTicket() {
    return DSTouchable(
      onPress: _chooseCoupon,
      child: Container(
        height: 56,
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12), color: DSColors.white),
        child: Row(
          children: [
            const SizedBox(width: 16),
            Text("我的券", style: Get.context!.t14.color_27292b(Get.context!)),
            const SizedBox(width: 4),
            Expanded(
              child: Obx(() {
                return chooseController.couponList.isNotEmpty
                    ? Text(
                        chooseController.couponList[chooseController.userChoose]
                                .couponName ??
                            "",
                        overflow: TextOverflow.ellipsis,
                        style: Get.context!.t12.color_858c96(Get.context!))
                    : Container();
              }),
            ),
            Obx(() {
              if ((chooseController.userChoose >= 0) &&
                  chooseController.couponList.isNotEmpty) {
                ///  优惠金额
                var count = '';
                var item =
                    chooseController.couponList[chooseController.userChoose];
                switch (item.typeCode) {
                  case "full_reduction_coupon":
                    count = item.rebatePriceYuan.toString();
                    break;
                  case "pre_charge_coupon":
                    count = item.rebatePriceYuan.toString();
                    break;
                  case "cash_coupon":
                    count = item.cashAmountYuan.toString();
                    break;
                }
                return Text("+￥$count",
                    style: Get.context!.t12.color_2e6dff(Get.context!));
              }
              return Container();
            }),
            // Text("+￥1000", style: Get.context!.t12.color_2e6dff(Get.context!)),
            Container(
              margin: const EdgeInsets.only(left: 10, right: 16),
              child: Icon(
                WBIcons.icon_forward_fill,
                color: DSColors.color_858C96,
                size: 14,
              ),
            )
          ],
        ),
      ),
    );
  }

  ///  支付选项
  Widget payWay() {
    return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12), color: DSColors.white),
        child: const ThirdPartyPayPopups());
  }

  ///  充值  提交
  Widget submit() {
    return DSTouchable(
      onPress: () {
        //  提交
      },
      child: Container(
          height: 44,
          width: MediaQuery.of(Get.context!).size.width - 24,
          margin: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: DSColors.main_color_blue),
          child: Text(
            "充值",
            style: Get.context!.t15.color_white(Get.context!),
          )),
    );
  }

  ///  选预充值券
  void _chooseCoupon() async {
    var price = "0";
    if (moneyIndex != -1) {
      price = moneyList[moneyIndex].toString();
    } else {
      if (inputController.text.isNotEmpty) {
        price = inputController.text;
      } else {
        price = "0";
      }
    }
    await Get.toNamed<dynamic>(MemberCardManagerKeys.chooseCouponPage,
        parameters: {
          "type": "1",
          "storeCode":
              controller.vipController.memberCardDetails.storeCode ?? "",
          "price": price
        });
  }

  ///  问号弹出框提示
  void _showHint() {
    showDialog<dynamic>(
        context: Get.context!,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              "预充值说明",
              style: context.t14.fw600.color_black(context),
            ),
            content: Text(
              "充值后可用于购买支付该商家的商品，如出现充值后需退款的问题，用户需与商家沟通并进行线下退款。",
              style: Get.context!.t14.color_27292b(Get.context!),
            ),
            actions: [
              DSTouchable(
                  onPress: () {
                    Get.back<dynamic>();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    child: Text(
                      "我知道了",
                      style: context.t14.color_2e6dff(context),
                    ),
                  ))
            ],
          );
        });
  }

  ///  刷新优惠券
  void _res() {
    var price = "0";
    if (moneyIndex != -1) {
      price = moneyList[moneyIndex].toString();
    } else {
      if (inputController.text.isNotEmpty) {
        price = inputController.text;
      } else {
        price = "0";
      }
    }
    try {
      chooseController.price = int.parse(price);
    } catch (e) {
      Logger().debug("price", error: e);
    }
    chooseController.getPreCharge(
        storeCode: controller.vipController.memberCardDetails.storeCode ?? "");
  }
}
