import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';

import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/setting_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

///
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
      backgroundColor: CustomTheme.gray_4,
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
                  onPress: () => _pressAction(0),
                ),
              ],
            ),
            // const SizedBox(height: 10),
            DSCellGroup(
              border: false,
              children: [
                DSCell(
                  title: '密码修改',
                  onPress: () => _pressAction(1),
                ),
                DSCell(
                  title: '支付密码',
                  onPress: () => _pressAction(2),
                ),
                DSCell(
                  border: false,
                  title: '认证中心',
                  onPress: () => _pressAction(3),
                ),
              ],
            ),
            const SizedBox(height: 10),
            DSCellGroup(
              border: false,
              children: [
                DSCell(
                  title: '使用手册',
                  onPress: () => _pressAction(4),
                ),
                DSCell(
                  border: false,
                  title: '隐私政策',
                  onPress: () => _pressAction(5),
                ),
              ],
            ),
            // const SizedBox(height: 10),
            DSCellGroup(
              border: false,
              children: [
                DSCell(
                  title: '清除缓存',
                  onPress: () => _pressAction(6),
                ),
                DSCell(
                  border: false,
                  title: '版本说明',
                  onPress: () => _pressAction(7),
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
                onPress: () => _pressAction(8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _pressAction(int index) {
    if (index == 0) {
      Get.toNamed<dynamic>(SettingPageKeys.info);
    } else if (index == 1) {
      Get.toNamed<dynamic>(SettingPageKeys.pswChange);
    } else if (index == 2) {
      Get.toNamed<dynamic>(SettingPageKeys.payPswSet);
    } else if (index == 3) {
      Get.toNamed<dynamic>(SettingPageKeys.authenticationCenter);
    } else if (index == 4) {
      Get.toNamed<dynamic>(SettingPageKeys.instructionManual);
    } else if (index == 5) {
      Get.toNamed<dynamic>(SettingPageKeys.applyAgreement,parameters: {"title":"隐私政策"});
    } else if (index == 6) {
      DSDialog.show(
          titleText: "预充值说明",
          labelText:
          "确定清除缓存吗？",
          confirmText: "确定",
          onConfirm: (){
            final _toastCancel = DSToast.show(type: DSToastType.loading, text: '正在清理缓存……');
            Timer(Duration(seconds: 2), ()  {
              print("2秒后执行");
              _toastCancel();
              DSToast.show(text:  "清除成功" as String);
            });

      }
      );

    } else if (index == 7) {
      Get.toNamed<dynamic>(SettingPageKeys.versionDsc);
    } else if (index == 8) {
      Get.find<SignController>().signOut().then((value) => Get.back<void>());
    }
  }







}
