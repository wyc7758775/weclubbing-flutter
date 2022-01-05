import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_route_kyes.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_functions_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/business_card_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:path/path.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 主要功能按钮部分
class BusinessCardFunctions extends StatelessWidget {
  ///
  BusinessCardFunctions({Key? key, this.editCallBack}) : super(key: key);

  /// 编辑回调
  final Function? editCallBack;

  /// 商务名片 控制器
  final _businessCardController = Get.find<BusinessCardController>();

  /// 获取当前主要的功能按钮
  List<Widget> getFunctions() {
    List<Widget> tempWidgets = [];

    for (var iconItem in _businessCardController.getFunctions()) {
      if (iconItem['isShow'] as bool) {
        tempWidgets.add(
          DSGridItem(
            text: iconItem['text'] as String,
            iconWidget: _buildIcon(iconItem['icon'] as IconData),
            textStyle: Get.context!.t13.fw400.color_27292b(Get.context!),
            onPress: () {
              if (iconItem['router'] != null) {
                _businessCardController.navRoutes<dynamic>(
                    iconItem['router'] as BusinessCardRouteKeys);
              } else {
                if (iconItem['text'] == BusinessFunctions.clerkEdit.tr) {
                  if (editCallBack != null) {
                    editCallBack!();
                  }
                  return;
                }
                _businessCardController
                    .handleFunction(iconItem['text'] as String);
              }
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
          child: DSGridTheme.merge(
            data: DSGridThemeData(
              itemContentSpacer: context.wbSize.s4,
              scrollBarIndicatorColor:
                  Color(_businessCardController.iconColors['bgColor']!),
            ),
            child: DSGrid(
              scrollable: true,
              columnNum: 3,
              scrollableLineNum: 6,
              children: getFunctions(),
            ),
          ),
        ),
        SizedBox(
          height: Get.context!.wbSize.s12,
        ),
      ],
    );
  }

  Widget _buildIcon(IconData icon) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Color(
              _businessCardController.iconColors['bgColor'] ?? 0xffffffff),
        ),
        width: Get.context!.wbSize.iconSize32,
        height: Get.context!.wbSize.iconSize32,
        child: Icon(
          icon,
          size: Get.context!.wbSize.iconSize20,
          color: Color(
              _businessCardController.iconColors['iconColor'] ?? 0xffffffff),
        ),
      ),
    );
  }
}
