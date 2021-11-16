import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_clerk_book_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_collection_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 通讯录-item
class SideNavigationItemPage extends StatelessWidget {
  /// 构造函数
  SideNavigationItemPage({
    this.item,
    this.onTap,
    Key? key,
  }) : super(key: key);

  /// 收藏表示
  final textByStatus = ['已收藏', '已申请', '已互相收藏', '已收藏'];

  ///
  final roleNames = ['共享合伙人', '事业合伙人', '企业管理'];

  /// item
  final GetClerkBookResponseData? item;

  /// 点击事件
  final Function(GetClerkBookResponseData? item)? onTap;

  /// 右边视图
  Container rightView() {
    return Container(
      height: 44,
      padding: const EdgeInsets.only(
        left: 8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  item?.name ?? "",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15,
                    color: DSColors.black,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: DSColors.color_5ABDFF,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  textByStatus[int.parse(item?.status ?? "0") - 1],
                  style: TextStyle(
                    fontSize: 11,
                    color: DSColors.white,
                  ),
                ),
              ),
            ],
          ),
          Text(
            item?.tagName ?? "",
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              color: DSColors.color_858C96,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: () {
        if (onTap != null) {
          onTap!(item);
        }
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          color: DSColors.white,
          padding: EdgeInsets.symmetric(
            horizontal: DSCommonStyles.spacingXs,
            vertical: DSCommonStyles.spacingXs,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                          item?.headimg ?? "",
                        ),
                        fit: BoxFit.contain,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  Expanded(
                    child: rightView(),
                  ),
                ],
              ),
              SizedBox(
                height: DSCommonStyles.spacingXs,
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                    ),
                    decoration: BoxDecoration(
                      color: DSColors.color_5ABDFF.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      roleNames[int.parse(item?.role ?? "0")],
                      style: TextStyle(
                        fontSize: 12,
                        color: DSColors.color_5ABDFF,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                      ),
                      decoration: BoxDecoration(
                        color: DSColors.color_FF6300.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        "团队人数: ${item?.memberCount ?? 0}",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: DSColors.color_FF6300,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: DSCommonStyles.spacingXs,
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "已收藏对方名片，赶紧去跟他交换名片吧",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        color: DSColors.color_858C96,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
