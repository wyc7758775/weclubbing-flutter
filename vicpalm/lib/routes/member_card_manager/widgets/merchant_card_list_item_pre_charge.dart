import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/pre_charge.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///  预充值item
class MerchantCardListItemPreCharge extends StatelessWidget {
  ///
  const MerchantCardListItemPreCharge(
      {Key? key, required this.item, this.showUnderscore})
      : super(key: key);

  ///  item
  final PreChargeListValue item;

  ///  下划线
  final bool? showUnderscore;

  @override
  Widget build(BuildContext context) {
    String iconUrl = (item.type == "consume")
        ? "https://weclubbing.oss-cn-shenzhen.aliyuncs.com/static/miniProgramBusiness/assets/member/pay_small.png"
        : "https://weclubbing.oss-cn-shenzhen.aliyuncs.com/static/miniProgramBusiness/assets/member/recharge_small.png";
    String time =
        DateTime.fromMillisecondsSinceEpoch(item.time ?? 0).toString();
    //去除小数点后
    time = time.substring(0, time.lastIndexOf('.'));
    return Column(
      children: [
        Container(
          height: 56,
          width: MediaQuery.of(context).size.width,
          color: DSColors.white,
          child: Row(
            children: [
              Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.all(12),
                child: DSImage.network(iconUrl),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.remark ?? "",
                      style: context.t12.color_black_70(context),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      time,
                      style: context.t12.color_black_40(context),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(right: 12),
                alignment: Alignment.center,
                child: Text(
                  "${item.type == 'consume' ? '-' : '+'}${(int.parse(item.amount ?? "")) / 100}",
                  style: context.t16.fw600.color_black(context),
                ),
              )
            ],
          ),
        ),
        //  分割线
        if (showUnderscore ?? false)
          Container(
            height: 0.5,
            color: DSColors.black12,
            margin: const EdgeInsets.symmetric(horizontal: 12),
          )
      ],
    );
  }
}
