import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 我的团队 销售item
class SelfTeamSellItem extends StatelessWidget {
  ///
  const SelfTeamSellItem({
    Key? key,
    required this.item,
  }) : super(key: key);

  ///
  final BusinessTeamOrderListList item;

  @override
  Widget build(BuildContext context) {
    String url = '';
    if (item.url != null) {
      final Map<String, dynamic> result =
          json.decode(item.url!) as Map<String, dynamic>;
      url = result["illustration"][0].toString();
    }

    return Container(
      height: 84,
      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(context.wbSize.radius12),
                child: DSImage.network(
                  url,
                  width: 60,
                  height: 60,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(
                width: context.wbSize.s4,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 100,
                    child: Text(
                      item.productName ?? '',
                      softWrap: false,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.t13.fw400.color_27292b(context),
                    ),
                  ),
                  Text(
                    DateTime.fromMillisecondsSinceEpoch(item.beginTime!)
                        .format(format: "yyyy-MM-dd")
                        .toString(),
                    style: context.t13.fw400.color_27292b(context),
                  ),
                ],
              )
            ],
          ),
          SizedBox(
            width: 120,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '¥${Util.getPriceInFen2yuan(item.totalPrice.toString())}',
                  style: context.t11.fw400.color_27292b(context),
                ),
                Text(
                  item.num.toString(),
                  style: context.t11.fw400.color_27292b(context),
                ),
                Text(
                  '¥${Util.getPriceInFen2yuan(item.brokerage.toString())}',
                  style: context.t11.fw400.color_27292b(context),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
