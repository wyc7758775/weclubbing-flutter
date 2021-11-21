import 'package:com_weclubbing_vicpalm/routes/card/widget/business_card_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 主要功能按钮部分
class BusinessCardFunctions extends StatelessWidget {
  ///
  const BusinessCardFunctions({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: Get.context!.wbSize.s12,
        ),
        BusinessCardBox(
          child: DSGrid(
            scrollable: true,
            columnNum: 3,
            scrollableLineNum: 6,
            children: [
              DSGridItem(
                text: "名片编辑",
                iconWidget: DSImage.asset(
                    'assets/images/user/user_tab_page/icon_position.png',
                    width: Get.context!.wbSize.s24,
                    height: Get.context!.wbSize.s24),
                onPress: () {},
              ),
              DSGridItem(
                text: "每日海报",
                iconWidget: DSImage.asset(
                    'assets/images/user/user_tab_page/icon_position.png',
                    width: Get.context!.wbSize.s24,
                    height: Get.context!.wbSize.s24),
                onPress: () {},
              ),
              DSGridItem(
                text: "分享名片",
                iconWidget: DSImage.asset(
                    'assets/images/user/user_tab_page/icon_position.png',
                    width: Get.context!.wbSize.s24,
                    height: Get.context!.wbSize.s24),
                onPress: () {},
              ),
              DSGridItem(
                text: "名片商城",
                iconWidget: DSImage.asset(
                    'assets/images/user/user_tab_page/icon_position.png',
                    width: Get.context!.wbSize.s24,
                    height: Get.context!.wbSize.s24),
                onPress: () {},
              ),
              DSGridItem(
                text: "企业同事",
                iconWidget: DSImage.asset(
                    'assets/images/user/user_tab_page/icon_position.png',
                    width: Get.context!.wbSize.s24,
                    height: Get.context!.wbSize.s24),
                onPress: () {},
              ),
              DSGridItem(
                text: "拍名片",
                iconWidget: DSImage.asset(
                    'assets/images/user/user_tab_page/icon_position.png',
                    width: Get.context!.wbSize.s24,
                    height: Get.context!.wbSize.s24),
                onPress: () {},
              ),
              DSGridItem(
                text: "联系电话",
                iconWidget: DSImage.asset(
                    'assets/images/user/user_tab_page/icon_position.png',
                    width: Get.context!.wbSize.s24,
                    height: Get.context!.wbSize.s24),
                onPress: () {},
              ),
              DSGridItem(
                text: "企业群聊",
                iconWidget: DSImage.asset(
                    'assets/images/user/user_tab_page/icon_position.png',
                    width: Get.context!.wbSize.s24,
                    height: Get.context!.wbSize.s24),
                onPress: () {},
              ),
              DSGridItem(
                text: "我的团队",
                iconWidget: DSImage.asset(
                    'assets/images/user/user_tab_page/icon_position.png',
                    width: Get.context!.wbSize.s24,
                    height: Get.context!.wbSize.s24),
                onPress: () {},
              ),
            ],
          ),
        ),
        SizedBox(
          height: Get.context!.wbSize.s12,
        ),
      ],
    );
  }
}
