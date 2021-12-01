import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/8/2 11:19
/// 说明: 海报名片-商品item
class PlacardCommodityItem extends StatelessWidget {
  /// 构造函数
  PlacardCommodityItem({
    Key? key,
    this.item,
  }) : super(key: key);

  /// 数据源
  final GetCardMallGoodsListResponseDataList? item;

  /// 0 到店 1 物流
  var _typeView = 0;

  /// 标识
  var _strProductType = "物流";

  ///
  void handleTypeCode() {
    if (item?.typeCode == "service") {
      _typeView = 0;
      _strProductType = "到店";
    } else if (item?.typeCode == "logistics") {
      _typeView = 1;
      if (item?.addressType == 'merchant') {
        _typeView = 0;
        _strProductType = "物流";
      }
    } else if (item?.typeCode == "virtual") {
      _typeView = 2;
      _strProductType = "虚拟";
    } else if (item?.typeCode == "deposit") {
      _typeView = 3;
      _strProductType = "定金";
    }
  }

  /// 处理头像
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
    handleTypeCode();
    return Container(
      child: Row(
        children: [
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
                  Text(
                    item?.title ?? "",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          "¥ ${item?.minPriceYuan}",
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
                        child: Text(
                          "${item?.total}人已购",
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
                              color: _typeView == 0
                                  ? const Color(0xff2fb0fb)
                                  : const Color(0xffffca27),
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: Text(
                              _strProductType,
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
                        size: 20,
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
