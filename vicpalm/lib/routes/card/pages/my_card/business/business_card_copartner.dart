import 'package:com_weclubbing_vicpalm/routes/card/widget/business_card_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 旗下精英
class BusinessCardCopartner extends StatelessWidget {
  ///
  const BusinessCardCopartner({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildContent(),
        SizedBox(
          height: Get.context!.wbSize.s12,
        )
      ],
    );
  }

  Widget _buildContent() {
    return BusinessCardBox(
        child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            DSImage.asset('assets/images/user/user_tab_page/icon_position.png',
                width: Get.context!.wbSize.s24,
                height: Get.context!.wbSize.s24),
            SizedBox(
              width: Get.context!.wbSize.s10,
            ),
            const Text('旗下精英'),
          ],
        ),
        _buildNumber()
      ],
    ));
  }

  Widget _buildNumber() {
    return Text.rich(TextSpan(children: [
      TextSpan(text: '10', style: Get.context!.t18.fw700),
      WidgetSpan(
          child: SizedBox(
        width: Get.context!.wbSize.s4,
      )),
      TextSpan(text: '人', style: Get.context!.t12),
    ]));
  }
}
