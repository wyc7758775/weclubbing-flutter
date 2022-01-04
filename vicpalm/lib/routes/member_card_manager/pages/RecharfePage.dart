import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/recharge_page_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/recharge_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/widgets/show_money.dart';
import 'package:flutter/material.dart';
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

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // 背景
            DSImage.asset("assets/images/membercard/bg_blue@3x.png"),
            peak(),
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
    return const ShowMoney(countMoney: "0", balance: "0");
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
}
