import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/widgets/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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
      height: 128,
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      decoration: BoxDecoration(
          color: DSColors.white, borderRadius: BorderRadius.circular(8.0)),
      child: Stack(
        children: [
          Column(
            children: [
              Row(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(16, 24, 0, 0),
                    child: Text(
                      widget.item.couponName ?? "",
                      style: context.t16.color_black(context).fw600,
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
                                    style:
                                        context.t28.color_2e6dff(context).fw600,
                                  ),
                                  Text(
                                    "折",
                                    style: context.t14.color_2e6dff(context),
                                  ),
                                ],
                              )
                            : Row(
                                children: [
                                  Text(
                                    "¥",
                                    style: context.t12.color_2e6dff(context),
                                  ),
                                  Text(
                                    count,
                                    style:
                                        context.t28.color_2e6dff(context).fw600,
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
                        "${widget.item.sTime}~${widget.item.eTime}",
                        style: context.t12.color_27292b(context),
                      ),
                    ),
                    Expanded(child: Container()),
                    Container(
                      margin: const EdgeInsets.fromLTRB(0, 0, 16, 0),
                      child: Text(
                        widget.item.typeCodeName ?? "",
                        style: context.t12.color_abb1b8(context),
                      ),
                    ),
                  ],
                ),
              ),
              DottedLine(width: 5, count: 25, color: DSColors.black12),
              Container(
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
                            border: Border.all(color: DSColors.main_color_blue),
                            borderRadius: BorderRadius.circular(50)),
                        child: Text(
                          "去使用",
                          style: context.t14.color_2e6dff(context),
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
                                margin: EdgeInsets.only(bottom: 2),
                                child: Text(
                                  "${e + 1}.${(widget.item.useRules ?? [])[e]}",
                                  style: context.t12.color_858c96(context),
                                ),
                              ))
                          .toList(),
                    )),
            ],
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: item.status == "1"
                ? DSImage.asset(
                    "assets/images/membercard/invalid_coupon@3x.png",
                    height: 128,
                  )
                : DSImage.asset(
                    "assets/images/membercard/invalid_used@3x.png",
                    height: 128,
                  ),
          )
        ],
      ),
    );
  }
}
