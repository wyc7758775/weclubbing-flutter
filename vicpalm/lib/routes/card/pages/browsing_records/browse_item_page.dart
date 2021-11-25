import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/browsing_records/get_min_brows_load_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 浏览记录-浏览-item
class BrowseItemPage extends StatelessWidget {
  /// 构造
  BrowseItemPage({
    this.item,
    this.onTap,
    Key? key,
  }) : super(key: key);

  /// 数据item
  GetMinBrowsLoadResponseData? item;

  /// 点击事件
  Function(GetMinBrowsLoadResponseData item)? onTap;

  @override
  Widget build(BuildContext context) {
    final headImg = item?.headimg;
    final position = item?.position;
    final name = item?.name;
    final phone = item?.phone;
    final merchantName = item?.merchantName;

    return DSTouchable(
      onPress: () {
        if (onTap != null && item != null) {
          onTap!(item!);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 16,
        ),
        decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: DSImage.network(
                headImg ?? "",
                width: 66,
                height: 66,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Container(
                height: 66,
                padding: const EdgeInsets.only(
                  left: 8,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: DSText(
                            data: name ?? "",
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                          ),
                          margin: const EdgeInsets.only(
                            left: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: DSText(
                            data: position ?? "",
                            style: TextStyle(
                              fontSize: 11,
                              color: DSColors.primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      phone ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: DSColors.color_858C96,
                      ),
                    ),
                    Text(
                      merchantName ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: DSColors.color_858C96,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
