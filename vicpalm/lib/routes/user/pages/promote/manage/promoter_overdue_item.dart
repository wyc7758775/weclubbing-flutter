import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_expire_mine_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_promoter_relation_merchant_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// create by 韦斌 on 2021/9/1 15:58
/// 说明: 用户推广企业列表item
class PromoterOverdueItem extends StatelessWidget {
  /// 构造函数
  const PromoterOverdueItem({
    required this.item,
    this.onItemPress,
    Key? key,
  }) : super(key: key);

  /// item 数据
  final GetExpireMineResponseDataList item;

  /// 点击事件
  final Function(GetExpireMineResponseDataList item)? onItemPress;

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: () {
        if (onItemPress != null) {
          onItemPress!(item);
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.all(DSCommonStyles.spacingSm),
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSText(
              data: item.name,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                color: DSColors.primaryColor,
              ),
              child: DSText(
                data: item.tagName,
                style: TextStyle(
                  fontSize: 12,
                  color: DSColors.white,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 5),
              width: MediaQuery.of(context).size.width,
              height: 1,
              color: DSColors.color_E5,
            ),
            Row(
              children: [
                const DSText(
                  data: "入驻始末时间",
                  style: TextStyle(
                    fontSize: 14,
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: DSCommonStyles.spacingSm),
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    border: Border.all(color: DSColors.red),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: DSText(
                    data: "免费入驻",
                    style: TextStyle(
                      fontSize: 10,
                      color: DSColors.red,
                    ),
                  ),
                ),
              ],
            ),
            DSText(
              data:
                  "${DateTime.fromMillisecondsSinceEpoch(item.checkInST!).format(format: "yyyy年MM月dd日 HH:mm:ss")} 至 ${DateTime.fromMillisecondsSinceEpoch(item.checkInET!).format(format: "yyyy年MM月dd日 HH:mm:ss")}",
              style: const TextStyle(
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
