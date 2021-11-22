import 'package:com_weclubbing_vicpalm/routes/card/widget/business_card_box.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 直播状态
class BusinessCardLive extends StatelessWidget {
  ///
  const BusinessCardLive({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
        child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            DSImage.asset('assets/images/user/user_tab_page/icon_position.png',
                width: Get.context!.wbSize.iconSize24,
                height: Get.context!.wbSize.iconSize24),
            SizedBox(
              width: Get.context!.wbSize.s10,
            ),
            const Text('正在直播中'),
          ],
        ),
        Row(
          children: [
            const Text('进入直播间'),
            SizedBox(
              width: Get.context!.wbSize.s10,
            ),
            Icon(Icons.arrow_forward_ios,
                size: context.wbSize.iconSize12, color: context.color_858c96),
          ],
        ),
      ],
    ));
  }
}
