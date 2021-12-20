import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/constants/protocol_urls.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/setting_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 设置
@GetXRouteGetPage(
  name: SettingPageKeys.setting,
  binding: SettingPageBinding,
  middlewares: [
    MustSignIn,
  ],
)
class SettingPage extends GetView<SettingController> {
  /// 构造
  const SettingPage({Key? key}) : super(key: key);

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '设置'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            DSCellGroup(
              border: false,
              children: [
                DSCell(
                  border: false,
                  title: '基本信息',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    Get.toNamed<void>(SettingPageKeys.settingUserInfo);
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            DSCellGroup(
              border: false,
              children: [
                DSCell(
                  title: '密码修改',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    Get.toNamed<void>(SettingPageKeys.settingChangePassword);
                  },
                ),
                DSCell(
                  title: '支付密码',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    Get.toNamed<void>(SettingPageKeys.settingChangePayPassword);
                  },
                ),
                DSCell(
                  border: false,
                  title: '认证中心',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    Get.toNamed<void>(
                        SettingPageKeys.settingAuthenticationCenter);
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            DSCellGroup(
              border: false,
              children: [
                DSCell(
                  title: '使用手册',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    Get.toNamed<void>(SettingPageKeys.settingInstructionManual);
                  },
                ),
                DSCell(
                  border: false,
                  title: '隐私政策',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: ProtocolUrls.privacyProtocol.gotoSimpleWebView,
                ),
              ],
            ),
            const SizedBox(height: 10),
            DSCellGroup(
              border: false,
              children: [
                DSCell(
                  title: '清除缓存',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {},
                ),
                DSCell(
                  border: false,
                  title: '版本说明',
                  arrowDirection: DSCellArrowDirection.right,
                  onPress: () {
                    Get.toNamed<void>(SettingPageKeys.settingVersionInfo);
                  },
                ),
              ],
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: DSButton(
                text: '退出登录',
                type: DSButtonType.primary,
                size: DSButtonSize.large,
                mainAxisSize: MainAxisSize.max,
                onPress: () {
                  Get.find<SignController>()
                      .signOut()
                      .then((value) => Get.back<void>());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
