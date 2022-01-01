import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/authentication_center_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/setting_get_authentication_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

/// 认证中心
@GetXRouteGetPage(
  name: SettingPageKeys.settingAuthenticationCenter,
  binding: SettingAuthenticationCenterBinding,
)
class SettingAuthenticationCenterPage
    extends GetView<SettingAuthenticationCenterController> {
  /// 构造
  const SettingAuthenticationCenterPage({Key? key}) : super(key: key);

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '认证中心'),
      body: DSLoader(
        request: controller.getAuthenticationInfo,
        builder: (context) {
          return Column(
            children: [
              const SizedBox(height: 12),
              DSCellGroup(
                children: [
                  DSCell(
                    leftIconWidget: Icon(
                      WBIcons.icon_square_cellphone_outline,
                      color: context.color_primary2,
                      size: 20,
                    ),
                    center: true,
                    title: '手机认证',
                    showArrow: true,
                    value: controller.validPhone.statusBoolString,
                    onPress: () {
                      Get.toNamed<void>(
                        controller.validPhone == 2
                            ? SettingPageKeys.settingAuthenticationPhone
                            : SettingPageKeys.settingAuthenticationPhoneChange,
                      );
                    },
                  ),
                  DSCell(
                    leftIconWidget: Icon(
                      WBIcons.icon_square_business_card_outline,
                      color: context.color_primary2,
                      size: 20,
                    ),
                    center: true,
                    title: '实名认证',
                    showArrow: true,
                    value: controller.idCardAuthInfo.statusString,
                    onPress: () {
                      Get.toNamed<void>(UserPageKeys.identityAuthentication);
                    },
                  ),
                  if (controller.isPromoter)
                    DSCell(
                      leftIconWidget: Icon(
                        WBIcons.icon_square_agreement_outline,
                        color: context.color_primary2,
                        size: 20,
                      ),
                      center: true,
                      title: '资质认证',
                      showArrow: true,
                      value: controller.licenseAuthInfo.statusString,
                      onPress: () {
                        Get.toNamed<void>(UserPageKeys.certificationPage);
                      },
                    ),
                  DSCell(
                    border: !GetPlatform.isIOS,
                    leftIconWidget: const Icon(
                      WBIcons.icon_wechat_outline,
                      color: Colors.green,
                      size: 20,
                    ),
                    center: true,
                    title: '微信认证',
                    showArrow: true,
                    value: controller.validWechat.statusBoolString,
                    onPress: () {
                      Get.toNamed<void>(
                          SettingPageKeys.settingAuthenticationWechat);
                    },
                  ),
                  if (GetPlatform.isIOS)
                    DSCell(
                      border: false,
                      leftIconWidget: Icon(
                        WBIcons.icon_apple_outline,
                        color: context.color_black,
                        size: 20,
                      ),
                      center: true,
                      title: '苹果认证',
                      showArrow: true,
                      value: controller.appleAuthInfo.statusBoolString,
                      onPress: () {
                        Get.toNamed<void>(
                            SettingPageKeys.settingAuthenticationApple);
                      },
                    ),
                ],
              )
            ],
          );
        },
      ),
    );
  }
}
