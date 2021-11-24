import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/business_card_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 主要功能按钮部分
class BusinessCardFunctions extends StatelessWidget {
  ///
  BusinessCardFunctions({Key? key}) : super(key: key);

  /// 商务名片 控制器
  final _businessCardController = Get.put(BusinessCardController());

  /// 获取当前主要的功能按钮
  List<Widget> getFunctions() {
    List<Widget> tempWidgets = [];

    for (var iconItem in _businessCardController.getFunctions()) {
      if (iconItem['isShow'] as bool) {
        tempWidgets.add(
          DSGridItem(
            text: iconItem['text'] as String,
            iconWidget: _buildIcon(iconItem['icon'] as String),
            onPress: () {
              _businessCardController
                  .handleFunction(iconItem['text'] as String);
            },
          ),
        );
      }
    }

    return tempWidgets;
  }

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
            children: getFunctions(),
          ),
        ),
        SizedBox(
          height: Get.context!.wbSize.s12,
        ),
      ],
    );
  }

  Widget _buildIcon(String icon) {
    return DSImage.asset(icon,
        width: Get.context!.wbSize.iconSize24,
        height: Get.context!.wbSize.iconSize24);
  }
}
