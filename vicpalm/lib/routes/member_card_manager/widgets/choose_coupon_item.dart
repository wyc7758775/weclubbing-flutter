import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/choose_coupon_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///
class ChooseCouponItem extends StatefulWidget {
  ///  构造
  ChooseCouponItem({
    Key? key,
    required this.item,
    this.showMsg = false,
    required this.index,
  }) : super(key: key);

  ///  实体
  final CouponList item;

  ///  下标
  final int index;

  ///  显示规则
  bool? showMsg;

  @override
  _ChooseCouponItemState createState() => _ChooseCouponItemState();
}

class _ChooseCouponItemState extends State<ChooseCouponItem> {
  ///  控制器
  final controller = Get.find<ChooseCouponController>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var item = widget.item;

    ///  优惠金额
    var count = '';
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

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Stack(
        children: [
          //背景
          DSImage.asset(
            "assets/images/membercard/coupon_item_bg@3x.png",
            height: 128,
          ),

          ///  推荐使用
          if (item.recommendUse == "1")
            Positioned(
              top: 0,
              left: 0,
              child: DSImage.asset(
                "assets/images/membercard/recommend@3x.png",
                height: 16,
                width: 38,
              ),
            ),
          // 内容
          DSTouchable(
            onPress: () {
              /// 充值金额打过需要的钱才能选
              if (controller.price >= item.meetPriceYuan!) {
                controller.userChoose == widget.index
                    ? controller.userChoose = -1
                    : controller.userChoose = widget.index;
              } else {
                DSToast.show(text: "需充值${item.meetPriceYuan}才能使用该券");
              }
            },
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.fromLTRB(16, 24, 0, 0),
                      child: Text(item.couponName ?? "",
                          style: context.t16.color_black(context).fw600),
                    ),
                    Expanded(child: Container()),
                    Container(
                      margin: const EdgeInsets.fromLTRB(0, 12, 12, 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          (item.typeCode == "discount_coupon")
                              ? Row(
                                  children: [
                                    Text(
                                      "${item.discountYuan}",
                                      style: item.status == "1"
                                          ? context.t28
                                              .color_2e6dff(context)
                                              .fw600
                                          : context.t28
                                              .color_white(context)
                                              .fw600,
                                    ),
                                    Text(
                                      "折",
                                      style: item.status == "1"
                                          ? context.t14.color_2e6dff(context)
                                          : context.t14.color_white(context),
                                    ),
                                  ],
                                )
                              : Row(
                                  children: [
                                    Text(
                                      "¥",
                                      style: item.status == "1"
                                          ? context.t12.color_2e6dff(context)
                                          : context.t12.color_white(context),
                                    ),
                                    Text(
                                      count,
                                      style: item.status == "1"
                                          ? context.t28
                                              .color_2e6dff(context)
                                              .fw600
                                          : context.t28
                                              .color_white(context)
                                              .fw600,
                                    ),
                                  ],
                                ),
                        ],
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 23),
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(16, 2, 0, 0),
                        child: Text(
                          "${item.sTime}~${item.eTime}",
                          style: item.status == "1"
                              ? context.t12.color_27292b(context)
                              : context.t12.color_white(context),
                        ),
                      ),
                      Expanded(child: Container()),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 0, 16, 0),
                        child: Text(
                          item.typeCodeName ?? "",
                          style: item.status == "1"
                              ? context.t12.color_abb1b8(context)
                              : context.t12.color_white(context),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            widget.showMsg = !widget.showMsg!;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(16, 12, 0, 12),
                          child: Row(
                            children: [
                              Text(
                                "使用规则",
                                style: context.t12.color_abb1b8(context),
                              ),
                              widget.showMsg!
                                  ? Icon(
                                      Icons.keyboard_arrow_up,
                                      size: 16,
                                      color: DSColors.black9,
                                    )
                                  : Icon(
                                      Icons.keyboard_arrow_down,
                                      size: 16,
                                      color: DSColors.black9,
                                    ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(child: Container()),
                      Container(
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.symmetric(
                            vertical: 3, horizontal: 10),
                        child: Obx(() => controller.userChoose == widget.index
                            ? Icon(WBIcons.icon_circle_check_fill,
                                color: DSColors.main_color_blue, size: 16)
                            : Icon(WBIcons.icon_circle_radio_outline,
                                color: DSColors.main_color_blue, size: 16)),
                      )
                    ],
                  ),
                ),
                widget.showMsg!
                    ? Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 16),
                        decoration: BoxDecoration(
                          color: DSColors.black26,
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(12),
                            bottomRight: Radius.circular(12),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: item.useRules!
                              .asMap()
                              .keys
                              .map((e) => Container(
                                    margin: const EdgeInsets.only(bottom: 2),
                                    child: Text(
                                      "${e + 1}.${(item.useRules ?? [])[e]}",
                                      style: context.t12.color_858c96(context),
                                    ),
                                  ))
                              .toList(),
                        ))
                    : Container()
              ],
            ),
          ),
        ],
      ),
    );
  }
}
