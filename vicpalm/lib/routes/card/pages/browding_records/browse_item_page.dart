import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 浏览记录-浏览-item
class BrowseItemPage extends StatelessWidget {
  /// 构造
  const BrowseItemPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: () {},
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
              child: Image.network(
                CardCommon.imgUrlOne,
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
                        const Flexible(
                          child: DSText(
                            data: "诸葛亮诸葛亮诸葛亮诸葛亮诸葛亮诸葛亮",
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
                            data: "事业合伙人",
                            style: TextStyle(
                              fontSize: 11,
                              color: DSColors.blue,
                            ),
                          ),
                        ),
                      ],
                    ),
                    DSText(
                      data:
                          "1989898997823198989899782319898989978231989898997823",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: DSColors.color_858C96,
                      ),
                    ),
                    DSText(
                      data: "广西掌胜科技有限公司广西掌胜科技有限公司广西掌胜科技有限公司广西掌胜科技有限公司",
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
