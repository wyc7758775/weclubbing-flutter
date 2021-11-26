import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///缴费途径
class PaymentChannels extends StatelessWidget {
  ///
  const PaymentChannels({
    Key? key,
    this.stepOnlineOnce = 0,
    this.stepOnlineMore = 0,
    this.stepDeposit = 0,
    this.stepOfflineOnce = 0,
    required this.callback,
  }) : super(key: key);

  ///stepOnlineOnce在线一次支付
  final int stepOnlineOnce;

  ///stepOnlineMore在线多次支付
  final int stepOnlineMore;

  ///stepDeposit定金支付，先线上在线下
  final int stepDeposit;

  ///stepOfflineOnce线下一次支付
  final int stepOfflineOnce;

  ///回调函数
  final Function callback;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 500,
      decoration: BoxDecoration(
          color: context.color_ffffff,
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16.0), topRight: Radius.circular(16.0))),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(child: SizedBox()),
              SizedBox(
                child: Text(
                  "选择缴费途径",
                  style: context.t16.normal,
                ),
              ),
              const Expanded(child: SizedBox()),
              DSTouchable(
                onPress: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.close,
                  size: 26,
                  color: context.color_black,
                ),
              )
            ],
          ),
          const SizedBox(height: 12),
          onLinePayWayView(context),
          onOffLinePayWayView(context),
        ],
      ),
    );
  }

  ///线上支付类型
  Widget onLinePayWayView(BuildContext context) {
    return Column(
      children: [
        if (stepOnlineMore == 1 || stepOnlineOnce == 1)
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "线上途径",
                style: context.t14.light,
              ),
            ],
          ),
        if (stepDeposit == 1 || stepOfflineOnce == 1) const SizedBox(height: 8),
        if (stepOnlineOnce == 1)
          DSTouchable(
            onPress: () {
              callback("stepOnlineOnce");
              Navigator.pop(context);
            },
            child: DSImage.asset(
                "assets/images/settlein/checkin_pay_way_default.png",
                width: 343,
                height: 72),
          ),
        if (stepOnlineMore == 1) const SizedBox(height: 12),
        if (stepOnlineMore == 1)
          DSTouchable(
            onPress: () {
              callback("stepOnlineMore");
              Navigator.pop(context);
            },
            child: DSImage.asset("assets/images/settlein/checkin_pay_way_a.png",
                width: 343, height: 72),
          ),
        if (stepOnlineMore == 1 || stepOnlineOnce == 1)
          const SizedBox(height: 12),
      ],
    );
  }

  ///线xia支付类型
  Widget onOffLinePayWayView(BuildContext context) {
    return Column(
      children: [
        if (stepDeposit == 1 || stepOfflineOnce == 1)
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "线下途径",
                style: context.t14.light,
              ),
            ],
          ),
        if (stepDeposit == 1 || stepOfflineOnce == 1) const SizedBox(height: 8),
        if (stepDeposit == 1)
          DSTouchable(
            onPress: () {
              callback("stepDeposit");
              Navigator.pop(context);
            },
            child: DSImage.asset("assets/images/settlein/checkin_pay_way_b.png",
                width: 343, height: 72),
          ),
        if (stepOfflineOnce == 1) const SizedBox(height: 12),
        if (stepOfflineOnce == 1)
          DSTouchable(
            onPress: () {
              callback("stepOfflineOnce");
              Navigator.pop(context);
            },
            child: DSImage.asset("assets/images/settlein/checkin_pay_way_c.png",
                width: 343, height: 72),
          ),
        if (stepDeposit == 1 || stepOfflineOnce == 1)
          const SizedBox(height: 12),
      ],
    );
  }
}
