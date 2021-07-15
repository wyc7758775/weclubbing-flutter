import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 名片交换记录-item
class ExchangeBusinessCardsItemPage extends StatelessWidget {
  /// 构造函数
  const ExchangeBusinessCardsItemPage({Key? key}) : super(key: key);

  /// 按钮
  Widget buttonView() {
    return DSTouchable(
      onPress: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 2,
        ),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(4),
        ),
        child: DSText(
          data: "同意",
          style: TextStyle(
            fontSize: 12,
            color: DSColors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Image.network(
              CardCommon.imgUrlOne,
              width: 40,
              height: 40,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(
                left: 12,
              ),
              padding: const EdgeInsets.only(
                bottom: 12,
              ),
              decoration: const BoxDecoration(
                // color: Colors.red,
                border: Border(
                  bottom: BorderSide(),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 40,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: const [
                                  Expanded(
                                    child: DSText(
                                      data:
                                          "诸葛亮诸葛亮诸葛亮诸诸葛亮诸葛亮诸葛亮诸诸葛亮诸葛亮诸葛亮诸诸葛亮诸葛亮诸葛亮诸",
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  // buttonView(),
                                ],
                              ),
                              DSText(
                                data:
                                    "1112123221232123123123111212322123212312312311121232212321231231231112123221232123123123",
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: DSColors.color_858C96,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 2,
                          ),
                          child: DSText(
                            data:
                                '广西掌胜科技有科技有限公司广西掌胜科技有科技有限公司广西掌胜科技有科技有限公司广西掌胜科技有科技有限公司',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: DSColors.color_858C96,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  buttonView(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
