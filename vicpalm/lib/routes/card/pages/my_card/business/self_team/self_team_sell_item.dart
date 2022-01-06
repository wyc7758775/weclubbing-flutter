import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 我的团队 销售item
class SelfTeamSellItem extends StatelessWidget {
  ///
  const SelfTeamSellItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(context.wbSize.radius12),
                  color: Colors.red,
                ),
              ),
              SizedBox(
                width: context.wbSize.s4,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 100,
                    child: Text(
                      '可视电话封口机啊收到了房间里都是解放路口的斯洛伐克觉得撒娇分开了',
                      softWrap: false,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.t13.fw400.color_27292b(context),
                    ),
                  ),
                  Text(
                    '2020年02月12日',
                    style: context.t13.fw400.color_27292b(context),
                  ),
                ],
              )
            ],
          ),
          Container(
            width: 120,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '¥25.00',
                  style: context.t11.fw400.color_27292b(context),
                ),
                Text(
                  '0',
                  style: context.t11.fw400.color_27292b(context),
                ),
                Text(
                  '¥5.00',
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
