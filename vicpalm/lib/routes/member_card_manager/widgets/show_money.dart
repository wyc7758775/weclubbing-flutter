import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///  金额区域
class ShowMoney extends StatelessWidget {
  ///  构造
  const ShowMoney({Key? key, required this.countMoney, required this.balance})
      : super(key: key);

  ///  累计充值
  final String countMoney;

  ///  可用余额
  final String balance;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "¥$countMoney",
              overflow: TextOverflow.clip,
              style: context.t16.fw600.color_white(context),
            ),
            Text(
              "当前累计充值金额",
              style: context.t16.color_white(context),
            ),
          ],
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          width: 1,
          height: 30,
          color: DSColors.black26,
          // child: DSImage.asset(
          //   "assets/images/membercard/line@3x.png",
          //   width: 1,
          //   height: 40,
          // ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "¥$balance",
              overflow: TextOverflow.clip,
              style: context.t16.fw600.color_white(context),
            ),
            Text(
              "当前累计充值金额",
              style: context.t16.color_white(context),
            ),
          ],
        ),
      ],
    );
  }
}
