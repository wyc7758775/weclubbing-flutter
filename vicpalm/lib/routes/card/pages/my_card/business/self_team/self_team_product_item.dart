import 'dart:convert';

import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_product_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 我的团队 商品item
class SelfTeamProduct extends StatelessWidget {
  ///
  const SelfTeamProduct({
    Key? key,
    required this.item,
  }) : super(key: key);

  ///
  final BusinessTeamProductListList item;

  @override
  Widget build(BuildContext context) {
    String url = '';
    if (item.url != null) {
      final Map<String, dynamic> result =
          json.decode(item.url!) as Map<String, dynamic>;
      url = result["illustration"][0].toString();
    }
    return Expanded(
      child: SizedBox(
        width: 100,
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(context.wbSize.radius12),
              child: DSImage.network(
                url,
                width: 100,
                height: 100,
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(
              height: context.wbSize.s4,
            ),
            Padding(
              padding: EdgeInsets.all(context.wbSize.s4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      item.title ?? '',
                      softWrap: false,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.t13.fw400.color_27292b(context),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: context.wbSize.s4,
            ),
            _buildSellCount(),
          ],
        ),
      ),
    );
  }

  Widget _buildSellCount() {
    final _nameFontStyles = Get.context!.t13.fw400.color_2e6dff(Get.context!);
    final _valueFontStyles = Get.context!.t13.fw400.color_27292b(Get.context!);
    final context = Get.context!.wbSize;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        context.s4,
        0,
        context.s4,
        context.s4,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                '总数量:',
                style: _nameFontStyles,
              ),
              Text(
                '4',
                style: _valueFontStyles,
              ),
            ],
          ),
          Row(
            children: [
              Text(
                '总收益:',
                style: _nameFontStyles,
              ),
              Text(
                '44.00',
                style: _valueFontStyles,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
