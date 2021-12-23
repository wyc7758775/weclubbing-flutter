import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/7/27 09:39
/// 说明: 购物面板item
class ShoppingPanelItemPage extends StatelessWidget {
  /// 构造函数
  ShoppingPanelItemPage({
    Key? key,
    required this.item,
    this.onItem,
    this.onShare,
    this.isMineClerk = false,
    this.role = 0,
    this.parentUserId,
    this.isParent = false,
    this.isMerchant = false,
    this.clerkNode,
  }) : super(key: key);

  ///
  final GetCardMallGoodsListResponseDataList item;

  /// item点击事件
  Function(GetCardMallGoodsListResponseDataList item)? onItem;

  /// 分享
  Function()? onShare;

  ///
  bool isMineClerk;

  ///
  int role;

  ///
  dynamic parentUserId;

  ///
  bool isParent;

  ///
  bool isMerchant;

  ///
  String? clerkNode;

  /// 0 到店 1 物流
  var typeView = 0;

  ///
  var typeName = "";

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

  /// 处理
  void handleTypeCode() {
    if (item.product?.typeCode == "virtual") {
      typeView = 2;
      typeName = '虚拟';
    } else if (item.product?.typeCode == "deposit" ||
        item.product?.typeCode == "estate") {
      typeView = 3;
      typeName = '定金';
    } else if (item.product?.typeCode == "logistics") {
      typeView = 1;
      typeName = '物流';
      if (item.addressType == 'merchant') {
        typeName = '到店';
        typeView = 0;
      }
    } else if (item.product?.typeCode == "service") {
      typeView = 0;
      typeName = '到店';
    }
  }

  @override
  Widget build(BuildContext context) {
    handleTypeCode();

    var minPrice = item.minPrice != null
        ? Util.getPriceInFen2yuan(item.minPrice.toString())
        : "0";

    var maxPrice = item.maxPrice != null
        ? Util.getPriceInFen2yuan(item.maxPrice.toString())
        : "0";

    var stringPrice = minPrice;

    if (minPrice != maxPrice) {
      stringPrice += ' - ' + maxPrice;
    }

    var total = item.total;
    var map = <String, Map<String, String>>{};

    if (item.typeCode == "inreward" && item.inRewardEventProduct != null) {
      for (int i = 0; i < item.inRewardEventProduct!.length; i++) {
        final itemData = item.inRewardEventProduct![i];
        var data = <String, String>{};

        if (itemData.skuProperties != null) {
          /// 判断map是否已经存在这个key
          bool isExistenceKey = map.containsKey(itemData.skuProperties);
          if (isExistenceKey) {
            data = map[itemData.skuProperties]!;
            data["discountPrice"] = itemData.discountPrice.toString();
            data["bonus"] = itemData.bonus.toString();
            data["managerBonus"] = itemData.managerBonus.toString();
          } else {
            data["discountPrice"] = itemData.discountPrice.toString();
            data["bonus"] = itemData.bonus.toString();
            data["managerBonus"] = itemData.managerBonus.toString();
            map[itemData.skuProperties!] = data;
          }
        }
      }
    }

    //内部商城 共享合伙人提成，事业合伙人提成
    var minBonus = 0;
    var maxBonus = 0;
    var minManagerBonus = 0;
    var maxManagerBonus = 0;

    map.forEach((key, value) {
      if (minBonus == 0) {
        if (item.typeCode == "inreward") {
          minBonus = int.parse(value["bonus"] ?? "0");
          minManagerBonus = int.parse(value["managerBonus"] ?? "0");
        }
      }

      if (item.typeCode == "inreward") {
        if (int.parse(value["bonus"] ?? "0") < minBonus) {
          minBonus = int.parse(value["bonus"] ?? "0");
        }
        if (int.parse(value["bonus"] ?? "0") > maxBonus) {
          maxBonus = int.parse(value["bonus"] ?? "0");
        }
        if (int.parse(value["managerBonus"] ?? "0") < minManagerBonus) {
          minManagerBonus = int.parse(value["managerBonus"] ?? "0");
        }
        if (int.parse(value["managerBonus"] ?? "0") > maxManagerBonus) {
          maxManagerBonus = int.parse(value["managerBonus"] ?? "0");
        }
      }
    });

    var stringBonus = "0";

    var stringManageBonus = "0";

    var orgiolBonus =
        minBonus != 0 ? Util.getPriceInFen2yuan(minBonus.toString()) : 0;

    var orgiolManageBonus = minManagerBonus != 0
        ? Util.getPriceInFen2yuan(minManagerBonus.toString())
        : 0;

    if (isMineClerk) {
      if (role == 0) {
        if (minBonus != 0) {
          stringBonus = Util.getPriceInFen2yuan(minBonus.toString());
        }
      } else if (role == 1) {
        if (parentUserId != null) {
          if (minBonus != 0) {
            stringBonus = Util.getPriceInFen2yuan(minBonus.toString());
          }
        } else {
          if (minBonus != 0 && minManagerBonus != 0) {
            stringBonus = Util.getPriceInFen2yuan(minBonus.toString()) +
                "+" +
                Util.getPriceInFen2yuan(minManagerBonus.toString());
          }
        }
        if (minManagerBonus != 0) {
          stringManageBonus =
              Util.getPriceInFen2yuan(minManagerBonus.toString());
        }
      } else if (role == 2) {
        if (minBonus != 0 && minManagerBonus != 0) {
          stringBonus = Util.getPriceInFen2yuan(minBonus.toString()) +
              "+" +
              Util.getPriceInFen2yuan(minManagerBonus.toString());
        }
      }
    } else if (isMerchant) {
      if (minBonus != 0 && minManagerBonus != 0) {
        stringBonus = Util.getPriceInFen2yuan(minBonus.toString()) +
            "+" +
            Util.getPriceInFen2yuan(minManagerBonus.toString());
      }
    }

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
                              stringPrice,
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
                                "$total人已购",
                                overflow: TextOverflow.ellipsis,
                                style: context.t11,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        // margin: const EdgeInsets.only(top: 2),
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        color: typeView == 0
                            ? const Color(0xff2fb0fb)
                            : const Color(0xffffca27),
                        child: Text(
                          typeName,
                          style: TextStyle(
                            color: DSColors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      if (isMineClerk)
                        Column(
                          children: [
                            if (role == 1 || role == 2)
                              Row(
                                children: [
                                  dividedIntoItem(
                                    hint: "事业合伙人提成1:",
                                    text: "¥ $orgiolManageBonus",
                                  ),
                                  dividedIntoItem(
                                    hint: "共享合伙人提成:",
                                    text: "¥ $orgiolBonus",
                                  ),
                                ],
                              ),
                            if (role == 1)
                              Row(
                                children: [
                                  dividedIntoItem(
                                    hint: "我销售可获:",
                                    text: "¥ $stringBonus",
                                    fontSize: 8,
                                  ),
                                  dividedIntoItem(
                                    hint: "下级销售我获:",
                                    text: "¥ $stringManageBonus返佣",
                                    fontSize: 8,
                                  ),
                                ],
                              ),
                          ],
                        ),
                      if (isMerchant)
                        Row(
                          children: [
                            dividedIntoItem(
                              hint: "事业合伙人提成:",
                              text: "¥ $orgiolManageBonus",
                            ),
                            dividedIntoItem(
                              hint: "共享合伙人提成:",
                              text: "¥ $orgiolBonus",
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
