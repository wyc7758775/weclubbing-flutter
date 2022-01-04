import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 商务名片 - 预览
class BusinessCardPreview extends StatelessWidget {
  ///
  const BusinessCardPreview({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: MediaQuery.of(context).padding.bottom,
      width: MediaQuery.of(context).size.width,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DSButton(
              onPress: () {
                Navigator.pop(context);
              },
              type: DSButtonType.primary,
              size: DSButtonSize.large,
              text: "back_edit".tr,
            ),
            SizedBox(
              width: context.wbSize.s12,
            ),
            DSButton(
              onPress: () {
                Get.put(EditCardController()).handleData().then((value) {
                  if (value) {
                    Get.back<dynamic>(result: "refresh");
                  }
                });
              },
              type: DSButtonType.primary,
              size: DSButtonSize.large,
              text: "save".tr,
            ),
          ],
        ),
      ),
    );
  }
}
