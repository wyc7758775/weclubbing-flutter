import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 我的团队 商品item
class SelfTeamProduct extends StatelessWidget {
  ///
  const SelfTeamProduct({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: 100,
        child: Column(
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(context.wbSize.radius12),
                color: Colors.red,
              ),
            ),
            SizedBox(
              height: context.wbSize.s4,
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '白色大天时地利家里来了睡了快到家了',
                    softWrap: false,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.t13.fw400.color_27292b(context),
                  ),
                ),
              ],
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
    return Column(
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
    );
  }
}
