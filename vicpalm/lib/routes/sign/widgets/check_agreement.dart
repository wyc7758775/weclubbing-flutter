import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_web_view.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/tooltip/tooltip.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 登录协议
class SignCheckAgreement extends GetView<SignController> {
  /// 构造
  const SignCheckAgreement({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final _icon = controller.isCheckAgreement
          ? const DSIcon(
              icon: Icons.check_circle_outline,
              size: 20,
              color: CustomTheme.primary,
            )
          : const DSIcon(
              icon: Icons.radio_button_unchecked,
              size: 20,
              color: CustomTheme.primary,
            );
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DSTouchable(
            onPress: _toggleUserAgreement,
            child: Row(
              children: [
                DSTooltip(
                  controller: controller.agreementTooltipController,
                  tailLength: 8.0,
                  tailBaseWidth: 8.0,
                  preferredDirection: AxisDirection.up,
                  isModal: false,
                  backgroundColor: CustomTheme.black,
                  content: Padding(
                    padding: const EdgeInsets.all(10),
                    child: DSText(
                      data: '请阅读并勾选协议',
                      style:
                          CustomTheme.body.copyWith(color: CustomTheme.white),
                    ),
                  ),
                  showTooltipHandle: () => controller.isCheckAgreement,
                  child: _icon,
                ),
                const SizedBox(width: 4),
                const DSText(
                  data: '已阅读并同意',
                  style: CustomTheme.title5,
                ),
              ],
            ),
          ),
          DSTouchable(
            onPress: _gotoUserAgreement,
            child: DSText(
              data: '"用户协议"',
              style: CustomTheme.title5.copyWith(color: CustomTheme.primary),
            ),
          ),
        ],
      );
    });
  }

  void _toggleUserAgreement() {
    controller.isCheckAgreement = !controller.isCheckAgreement;
  }

  void _gotoUserAgreement() {
    Get.toNamed<void>(
      BasePageKeys.simpleWebView,
      arguments: const SimpleWebViewProps(
        title: '用户协议',
        url: Urls.userAgreementUrl,
      ),
    );
  }
}
