import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

/// create by 韦斌 on 2021/8/2 11:19
/// 说明: 海报名片-商品item
class PlacardCommodityItem extends StatelessWidget {
  /// 构造函数
  const PlacardCommodityItem({
    Key? key,
    this.item,
  }) : super(key: key);

  ///
  final GetCardMallGoodsListResponseDataList? item;

  ///
  Widget handleFileJson() {
    if (item?.fileJson != null) {
      final Map<String, dynamic> result =
          json.decode(item!.fileJson!) as Map<String, dynamic>;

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

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          // ClipRRect(
          //   borderRadius: BorderRadius.circular(5),
          //   child: Image.network(
          //     CardCommon.imgUrlOne,
          //     width: 80,
          //     height: 80,
          //     fit: BoxFit.cover,
          //   ),
          // ),
          handleFileJson(),
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(
                left: 10,
              ),
              height: 80,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DSText(
                    data: item?.title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: DSText(
                          data: "¥ ${item?.minPriceYuan}",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: DSColors.red,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 7,
                        ),
                        child: DSText(
                          data: "${item?.total}人已购",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: DSColors.color_9E,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            decoration: BoxDecoration(
                              color: DSColors.blue,
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: DSText(
                              data: "到店",
                              style: TextStyle(
                                color: DSColors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: DSText(
                              data: "到店",
                              style: TextStyle(
                                color: DSColors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Icon(
                        Icons.shopping_cart_outlined,
                        color: DSColors.blue,
                        size: 22,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
