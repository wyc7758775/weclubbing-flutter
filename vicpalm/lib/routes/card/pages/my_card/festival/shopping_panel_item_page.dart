import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/27 09:39
/// 说明: 购物面板item
class ShoppingPanelItemPage extends StatelessWidget {
  /// 构造函数
  ShoppingPanelItemPage({
    Key? key,
    required this.item,
    this.onItem,
  }) : super(key: key);

  ///
  final GetCardMallGoodsListResponseDataList item;

  /// item点击事件
  Function(GetCardMallGoodsListResponseDataList item)? onItem;

  ///
  Widget handleFileJson() {
    if (item.fileJson != null) {
      final Map<String, dynamic> result =
          json.decode(item.fileJson!) as Map<String, dynamic>;

      if (result["illustration"][0] != null) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: DSImage.network(
            result["illustration"][0].toString(),
            width: 90,
            height: 90,
            fit: BoxFit.fill,
          ),
        );
      } else {
        return Container();
      }
    }

    return Container();
  }

  ///
  Widget dividedIntoItem({
    String? hint,
    String? text,
    Color? hintColor = Colors.blue,
    Color? textColor = Colors.red,
    double? fontSize = 10,
  }) {
    return Expanded(
      child: Row(
        children: [
          Text(
            hint ?? "",
            style: TextStyle(
              color: hintColor,
              fontSize: fontSize,
            ),
          ),
          Expanded(
            child: Text(
              text ?? "",
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: textColor,
                fontSize: fontSize,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 处理分佣
  Widget handleDividedInto() {
    if ((item.inRewardEventProduct ?? []).isNotEmpty) {
      if (item.inRewardEventProduct!.length == 1) {
        return Row(
          children: [
            dividedIntoItem(
              hint: "事业合伙人提成:",
              text: ((item.inRewardEventProduct?[0].managerBonus ?? 0) / 100)
                  .toString(),
            ),
            dividedIntoItem(
              hint: "共享合伙人提成:",
              text:
                  ((item.inRewardEventProduct?[0].bonus ?? 0) / 100).toString(),
            ),
          ],
        );
      } else if (item.inRewardEventProduct!.length == 2) {
        return Column(
          children: [
            Row(
              children: [
                dividedIntoItem(
                  hint: "事业合伙人提成:",
                  text:
                      ((item.inRewardEventProduct?[0].managerBonus ?? 0) / 100)
                          .toString(),
                ),
                dividedIntoItem(
                  hint: "共享合伙人提成:",
                  text: ((item.inRewardEventProduct?[0].bonus ?? 0) / 100)
                      .toString(),
                ),
              ],
            ),
            Row(
              children: [
                dividedIntoItem(
                  hint: "我销售可获:",
                  text:
                      ((item.inRewardEventProduct?[0].managerBonus ?? 0) / 100)
                          .toString(),
                  fontSize: 8,
                ),
                dividedIntoItem(
                  hint: "下级销售我获:",
                  text: ((item.inRewardEventProduct?[0].bonus ?? 0) / 100)
                      .toString(),
                  fontSize: 8,
                ),
              ],
            ),
          ],
        );
      } else {}
    }

    return Container();
  }

  @override
  Widget build(BuildContext context) {
    handleDividedInto();
    return DSTouchable(
      onPress: () {
        if (onItem != null) {
          onItem!(item);
        }
      },
      child: Column(
        children: [
          Row(
            children: [
              handleFileJson(),
              Expanded(
                child: Container(
                  height: 90,
                  padding: const EdgeInsets.only(
                    left: 12,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title ?? "",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15,
                          color: DSColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              item.minPriceYuan ?? "",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.red,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 20,
                                top: 2,
                              ),
                              child: Text(
                                "${item.total}人已购",
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        // margin: const EdgeInsets.only(top: 2),
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        color: Colors.yellow,
                        child: Text(
                          "物流",
                          style: TextStyle(
                            color: DSColors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      handleDividedInto(),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.only(
              top: 15,
            ),
            width: MediaQuery.of(context).size.width,
            height: 1,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
