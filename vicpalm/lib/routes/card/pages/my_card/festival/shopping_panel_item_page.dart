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
  Function? onItem;

  ///
  Widget handleFileJson() {
    if (item.fileJson != null) {
      final Map<String, dynamic> result =
          json.decode(item.fileJson!) as Map<String, dynamic>;

      if (result["illustration"][0] != null) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: Image.network(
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

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: () {
        if (onItem != null) {
          onItem!();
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DSText(
                            data: item.title,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            children: [
                              Flexible(
                                child: DSText(
                                  data: item.minPriceYuan,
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
                                  child: DSText(
                                    data: "${item.total}人已购",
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
                            margin: const EdgeInsets.only(top: 2),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            color: Colors.yellow,
                            child: DSText(
                              data: "物流",
                              style: TextStyle(
                                color: DSColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          DSText(
                            data: "共享合伙人提成:",
                            style: TextStyle(
                              color: DSColors.blue,
                              fontSize: 12,
                            ),
                          ),
                          Expanded(
                            child: DSText(
                              data: "100100100100100100100100100100",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.red,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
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
