import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///  票item
class TicketItem extends StatefulWidget {
  ///  构造
  TicketItem({Key? key, required this.item, this.showMsg = false, this.onPress})
      : super(key: key);

  ///  实体
  final CouponList item;

  /// 点击
  VoidCallback? onPress;

  ///  使用规则
  bool? showMsg;

  @override
  _TicketItemState createState() => _TicketItemState();
}

class _TicketItemState extends State<TicketItem> {
  @override
  Widget build(BuildContext context) {
    final item = widget.item;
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
          Container(
            child: item.status == "1"
                ? DSImage.asset(
                    "assets/images/membercard/coupon_item_bg@3x.png",
                    height: 128,
                  )
                : DSImage.asset(
                    "assets/images/membercard/coupon_item_invalid_bg@3x.png",
                    height: 128,
                  ),
          ),
          // 内容
          Column(
            children: [
              Row(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(16, 24, 0, 0),
                    child: Text(
                      item.couponName ?? "",
                      style: item.status == "1"
                          ? context.t16.color_black(context).fw600
                          : context.t16.color_white(context).fw600,
                    ),
                  ),
                  Expanded(child: Container()),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 12, 12, 0),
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
                margin: const EdgeInsets.only(top: 8, bottom: 8),
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(12)),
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
                    GestureDetector(
                      onTap: widget.onPress,
                      child: Container(
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.symmetric(
                            vertical: 3, horizontal: 10),
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: item.status == "1"
                                    ? DSColors.main_color_blue
                                    : DSColors.color_DADEE2),
                            borderRadius: BorderRadius.circular(50)),
                        child: Text(
                          "去使用",
                          style: item.status == "1"
                              ? context.t14.color_2e6dff(context)
                              : context.t14.color_dadee2(context),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              if (widget.showMsg!)
                Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    decoration: BoxDecoration(
                      color: DSColors.black26,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: widget.item.useRules!
                          .asMap()
                          .keys
                          .map((e) => Container(
                                margin: const EdgeInsets.only(bottom: 2),
                                child: Text(
                                  "${e + 1}.${(widget.item.useRules ?? [])[e]}",
                                  style: context.t12.color_858c96(context),
                                ),
                              ))
                          .toList(),
                    )),
            ],
          ),
          //  使用水印
          if (item.status == "2")
            Positioned(
                top: 12,
                right: 46,
                child: DSImage.asset(
                  "assets/images/membercard/invalid_used@3x.png",
                  height: 104,
                  width: 104,
                )),
          //  失效水印
          if (item.status == "3" || item.status == "4")
            Positioned(
                top: 12,
                right: 46,
                child: DSImage.asset(
                  "assets/images/membercard/invalid_coupon@3x.png",
                  height: 104,
                  width: 104,
                )),
        ],
      ),
    );
  }
}
