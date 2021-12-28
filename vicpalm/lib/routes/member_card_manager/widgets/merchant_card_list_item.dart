import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/growth_and_integral.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///  会员卡详情 积分、成长值、预充值列表Item
class MerchantCardListItem extends StatelessWidget {
  ///  构造
  const MerchantCardListItem(
      {Key? key, required this.item, this.showUnderscore})
      : super(key: key);

  ///  item
  final GrowthAndIntegralHistoryPageForClientValue item;

  ///  下划线
  final bool? showUnderscore;

  @override
  Widget build(BuildContext context) {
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
                child: DSImage.network(item.iconUrl ?? ""),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.remarks ?? "",
                      style: context.t12.color_black_70(context),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.createdTime ?? "",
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
                  ((item.value ?? -1) < 0)
                      ? item.valueStr ?? ""
                      : "+${item.valueStr}",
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
