import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/authentication_center_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: SettingPageKeys.settingAuthenticationPhone,
  binding: SettingAuthenticationCenterBinding,
)
class SettingAuthenticationPhonePage
    extends GetView<SettingAuthenticationCenterController> {
  ///
  const SettingAuthenticationPhonePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '手机认证'),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: AspectRatio(
                  aspectRatio: 2,
                  child: DSImage.asset(
                    'assets/images/setting/picture_phone.png',
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              Text(
                '已认证的手机号码',
                style: context.t18.fw500.color_primary(context),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    WBIcons.icon_square_cellphone_outline,
                    size: 16,
                    color: context.color_grey1,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    controller.userController.userInfo.phone ?? '',
                    style: context.t16.fw500,
                  ),
                ],
              ),
              const SizedBox(height: 36),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DSButton(
                  text: '更换手机号码',
                  type: DSButtonType.primary,
                  size: DSButtonSize.large,
                  mainAxisSize: MainAxisSize.max,
                  onPress: () {
                    Get.toNamed<void>(
                        SettingPageKeys.settingAuthenticationPhoneChange);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
