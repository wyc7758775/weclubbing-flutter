import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_route_kyes.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/business_card_box.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 名片签名
class BusinessCardSign extends StatelessWidget {
  ///
  BusinessCardSign({Key? key}) : super(key: key);

  /// 控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  /// 商务名片 控制器
  final _businessCardController = Get.find<BusinessCardController>();

  @override
  Widget build(BuildContext context) {
    final windowsWidth = MediaQuery.of(context).size.width;
    return Column(
      children: [
        SizedBox(
          width: windowsWidth,
          child: BusinessCardBox(
            child: DSTouchable(
              onPress: () {
                if (!_cardDetailController.isMind) return;
                _businessCardController
                    .navRoutes<dynamic>(BusinessCardRouteKeys.signIn);
              },
              child: Column(
                children: [
                  _buildTitle(),
                  SizedBox(
                    height: Get.context!.wbSize.s12,
                  ),
                  _buildContext()
                ],
              ),
            ),
          ),
        ),
        SizedBox(
          height: Get.context!.wbSize.s12,
        )
      ],
    );
  }

  Widget _buildTitle() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(
        'signContext'.tr,
        style: Get.context!.t16.fw700,
      ),
      if (_cardDetailController.isMind)
        Icon(
          WBIcons.icon_square_edit_outline,
          size: Get.context!.wbSize.s16,
          color: Color(_businessCardController.iconColors['bgColor']!),
        ),
    ]);
  }

  Widget _buildContext() {
    return DSLoader(
      request: () async {
        await _cardDetailController.getSignLast();
        return const DSLoaderEvent.done();
      },
      builder: (BuildContext context) => Obx(
        () => Row(
          children: [
            Expanded(
              child: Text(
                _cardDetailController.signContextLast,
                style: Get.context!.t13.fw500.color_27292b(Get.context!),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
