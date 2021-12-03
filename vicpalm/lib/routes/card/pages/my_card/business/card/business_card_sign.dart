import 'package:com_weclubbing_vicpalm/routes/card/widget/business_card_box.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 名片签名
class BusinessCardSign extends StatelessWidget {
  ///
  const BusinessCardSign({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final windowsWidth = MediaQuery.of(context).size.width;
    return Column(
      children: [
        SizedBox(
          width: windowsWidth,
          child: BusinessCardBox(
              child: Column(
            children: [
              _buildTitle(),
              SizedBox(
                height: Get.context!.wbSize.s12,
              ),
              _buildContext()
            ],
          )),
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
        '名片签名',
        style: Get.context!.t16.fw700,
      ),
      DSImage.asset('assets/images/user/user_tab_page/icon_position.png',
          width: Get.context!.wbSize.s16, height: Get.context!.wbSize.s16),
    ]);
  }

  Widget _buildContext() {
    return Row(
      children: [
        Container(
          child: Text('您好，这是我的名片，请惠存'),
        ),
      ],
    );
  }
}
