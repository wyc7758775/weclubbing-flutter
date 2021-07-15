import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 通讯录-item
class SideNavigationItemPage extends StatelessWidget {
  /// 构造函数
  const SideNavigationItemPage({Key? key}) : super(key: key);

  /// 右边视图
  Container rightView() {
    return Container(
      height: 66,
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
              const Expanded(
                child: DSText(
                  data: "马腾马腾马腾马腾马腾马腾马腾马腾马腾马腾马腾马腾",
                  overflow: TextOverflow.ellipsis,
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
                child: DSText(
                  data: "已收藏",
                  style: TextStyle(
                    fontSize: 11,
                    color: DSColors.white,
                  ),
                ),
              ),
            ],
          ),
          DSText(
            data: "丽人生活丽人生活丽人生活丽人生活丽人生活",
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: DSColors.color_858C96,
            ),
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
                child: DSText(
                  data: "事业合伙人",
                  style: TextStyle(
                    fontSize: 11,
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
                  child: DSText(
                    data: "我的团队2人我的团队2人我的团队2人我的团队2人我的团队2人",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: DSColors.color_FF6300,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        color: DSColors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: 6,
          vertical: 16,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 66,
                  height: 66,
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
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
            const SizedBox(
              height: 6,
            ),
            Row(
              children: [
                const SizedBox(
                  width: 66,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                    ),
                    child: DSText(
                      data: "已收藏对方名片，赶紧去跟他交换名片吧赶紧去跟他交换名片吧",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        color: DSColors.color_858C96,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
