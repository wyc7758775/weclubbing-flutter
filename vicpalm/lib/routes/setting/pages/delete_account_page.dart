import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

/// 注销账户
@GetXRouteGetPage(
  name: SettingPageKeys.settingDeleteAccount,
  binding: SettingBinding,
)
class SettingDeleteAccountPage extends GetView<void> {
  /// 构造
  const SettingDeleteAccountPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color_white,
      appBar: const DSNavBar(titleText: '账户注销'),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: AspectRatio(
                  aspectRatio: 2,
                  child: DSImage.asset(
                    'assets/images/setting/picture_warn.png',
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "注销规则",
                style: context.t18.fw500,
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  '1、注销后您将无法登陆、使用本账号。\n\n2、注销后该账号的个人资料何历史信息（包括但不限于用户名、头像、需求、订单记录、绑定信息等）都将无法找回。\n\n3、注销后您该账号已绑定的手机号、微信、微博等账号关联将无法登陆至平台，所有关联信息将被清除。',
                  style: context.t16.fw500,
                ),
              ),
              const SizedBox(height: 36),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DSButton(
                  text: '申请注销',
                  type: DSButtonType.primary,
                  size: DSButtonSize.large,
                  mainAxisSize: MainAxisSize.max,
                  onPress: () {
                    Get.toNamed<dynamic>(
                        SettingPageKeys.settingDeleteAccountAction);
                  },
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "注销不可逆，请谨慎操作",
                style: context.t14.fw500,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
