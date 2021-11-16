import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_apply_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 名片交换记录-item
class ExchangeBusinessCardsItemPage extends StatelessWidget {
  /// 构造函数
  ExchangeBusinessCardsItemPage({
    this.isShowBorder = true,
    this.item,
    this.onTap,
    this.onAgree,
    Key? key,
  }) : super(key: key);

  /// 是否显示下划线
  final bool isShowBorder;

  /// item
  GetApplyListResponseData? item;

  /// 点击回调
  Function(GetApplyListResponseData? item)? onTap;

  /// 同意回调
  Function(GetApplyListResponseData? item)? onAgree;

  /// 按钮
  Widget buttonView() {
    const textByStatus = ['异常', '同意', '已添加', "已过期"];
    const textByLabel = {
      'ongoing': '进行中',
      'added': '已添加',
      'expired': '已过期',
    };

    final status = int.parse(item?.status ?? "1");

    var currentText = textByStatus[status - 1];

    if (status != 2) {
      if (item?.recordLabel != null) {
        currentText = textByLabel[item?.recordLabel] ?? "已添加";
      }
    }

    Color bgColor = status == 2 ? DSColors.primaryColor : DSColors.borderColor;

    Color textColor = status == 2 ? DSColors.white : DSColors.color_DADEE2;

    return DSTouchable(
      onPress: () {
        if (onAgree != null) {
          onAgree!(item);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 2,
        ),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          currentText,
          style: TextStyle(
            fontSize: 12,
            color: textColor,
          ),
        ),
      ),
    );
  }

  /// 旧代码
  Widget oldItemView() {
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
                                    child: Text(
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
                              Text(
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
                          child: Text(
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

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: () {
        if (onTap != null) {
          onTap!(item);
        }
      },
      child: Container(
        color: Colors.white,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: DSCommonStyles.spacingSm),
          padding: EdgeInsets.symmetric(vertical: DSCommonStyles.spacingSm),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              bottom: isShowBorder
                  ? BorderSide(color: DSColors.borderColor)
                  : BorderSide.none,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: DSImage.network(
                        item?.headimg ?? "",
                        width: 40,
                        height: 40,
                        // fit: BoxFit.cover,
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          item?.name ?? "",
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                            color: DSColors.black,
                          ),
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
    );
  }
}
