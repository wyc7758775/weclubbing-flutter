import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_route_kyes.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/business_card_box.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 直播状态
class BusinessCardLive extends StatelessWidget {
  ///
  BusinessCardLive({Key? key}) : super(key: key);

  ///  商务名片控制器
  final _businessCardController = Get.find<BusinessCardController>();

  /// 名片详情数据控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  @override
  Widget build(BuildContext context) {
    if (_cardDetailController.cardDetails.live == null ||
        _cardDetailController.cardDetails.live == '0') {
      return const SizedBox.shrink();
    }
    return Column(
      children: [
        _buildContext(context),
        SizedBox(
          height: Get.context!.wbSize.s12,
        ),
      ],
    );
  }

  Widget _buildContext(BuildContext context) {
    return BusinessCardBox(
      child: DSTouchable(
          onPress: () {
            _businessCardController
                .navRoutes<dynamic>(BusinessCardRouteKeys.liveRoom);
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  DSImage.asset(
                      'assets/images/user/user_tab_page/icon_position.png',
                      width: Get.context!.wbSize.iconSize24,
                      height: Get.context!.wbSize.iconSize24),
                  SizedBox(
                    width: Get.context!.wbSize.s10,
                  ),
                  Text('living'.tr),
                ],
              ),
              Row(
                children: [
                  Text('go_to_live'.tr),
                  SizedBox(
                    width: Get.context!.wbSize.s10,
                  ),
                  Icon(Icons.arrow_forward_ios,
                      size: context.wbSize.iconSize12,
                      color: context.color_858c96),
                ],
              ),
            ],
          )),
    );
  }
}
