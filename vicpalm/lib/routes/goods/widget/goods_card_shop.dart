import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 商品名片商城
class GoodsCardShop extends StatelessWidget {
  ///
  GoodsCardShop({Key? key, required this.goodsInfo}) : super(key: key);

  /// 商品实体
  final GoodsInfo goodsInfo;

  /// 用户控制器
  final userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    if (userController.userInfo.id == null ||
        goodsInfo.goodsInfo?.typeCode != "inreward") {
      /// 未登录，或者不是名片商城的商品
      return Container();
    } else {
      List<Map<String, String>> list = [];

      int bonus = 0;
      if ((goodsInfo.goodsInfo?.inRewardEventProduct ?? []).isNotEmpty) {
        bonus = goodsInfo.goodsInfo?.inRewardEventProduct![0].bonus ?? 0;
      }
      int managerBonus = 0;
      if ((goodsInfo.goodsInfo?.inRewardEventProduct ?? []).isNotEmpty) {
        managerBonus =
            goodsInfo.goodsInfo?.inRewardEventProduct![0].managerBonus ?? 0;
      }

      String value1 = Util.getPriceInFen2yuan(bonus.toString());
      String value2 = Util.getPriceInFen2yuan(managerBonus.toString());
      String value3 =
          Util.getPriceInFen2yuan((managerBonus + bonus).toString());

      if (goodsInfo.userStatusOfMerchant == 0) {
        /// 显示  共享合伙人提成minBonus  如果两个不一样 xxx - xxx
        // if (goodsInfo.goodsInfo)
        list.add(<String, String>{"title": "共享合伙人提成", "value": "￥$value1"});
      } else if (goodsInfo.userStatusOfMerchant == 1) {
        /// 显示
        /// 共享合伙人提成minBonus  、事业合伙人提成minManagerBonus
        /// 我销售可获minBonus+minManagerBonus
        /// 下级销售我可获minManagerBonus

        list.add(<String, String>{"title": "事业合伙人提成", "value": value1});
        list.add(<String, String>{"title": "共享合伙人提成", "value": value2});
        list.add(<String, String>{"title": "我销售可获", "value": value3});
        list.add(<String, String>{"title": "下级销售我可获", "value": value2});
      } else if (goodsInfo.userStatusOfMerchant == 2) {
        /// 显示
        /// 共享合伙人提成minBonus  、事业合伙人提成minManagerBonus
        /// 我销售可获minBonus+minManagerBonus

        list.add(<String, String>{"title": "事业合伙人提成", "value": value1});
        list.add(<String, String>{"title": "共享合伙人提成", "value": value2});
        list.add(<String, String>{"title": "我销售可获", "value": value2});
      }

      return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          double cellWidth = list.length > 1
              ? (constraints.maxWidth - 8 - 24) / 2
              : constraints.maxWidth;
          return Container(
            margin: const EdgeInsets.only(top: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: DSColors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "名片商城",
                  style: TextStyle(
                      color: DSColors.black3,
                      fontSize: 14,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: list.map((Map<String, String> item) {
                          return Container(
                            width: cellWidth,
                            height: 71,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: DSColors.color_F8,
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    item["title"].toString(),
                                    style: TextStyle(
                                        color: DSColors.black3, fontSize: 12),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item["value"].toString(),
                                    style: TextStyle(
                                        color: DSColors.primaryColor,
                                        fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      );
    }
  }
}
