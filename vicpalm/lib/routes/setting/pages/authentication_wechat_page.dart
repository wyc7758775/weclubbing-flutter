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
  name: SettingPageKeys.settingAuthenticationWechat,
  binding: SettingAuthenticationCenterBinding,
)
class SettingAuthenticationWechatPage
    extends GetView<SettingAuthenticationCenterController> {
  ///
  const SettingAuthenticationWechatPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '微信认证'),
      body: SingleChildScrollView(
        child: Obx(() {
          final _validWechat = controller.validWechat == 2;
          final _wechatAuthInfo = controller.wechatAuthInfo;
          return Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: AspectRatio(
                    aspectRatio: 2,
                    child: DSImage.asset(
                      'assets/images/setting/picture_wechat.png',
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                if (_validWechat) ...[
                  Text(
                    '已认证的微信',
                    style: context.t18.fw500.color_primary(context),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (_wechatAuthInfo.headimgurl != null &&
                          _wechatAuthInfo.headimgurl!.isNotEmpty)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          clipBehavior: Clip.hardEdge,
                          child: DSImage.network(
                            _wechatAuthInfo.headimgurl!,
                            width: 24,
                            height: 24,
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          controller.userController.userInfo.phone ?? '',
                          style: context.t16.fw500,
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 36),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: DSButtonTheme.merge(
                    data: DSButtonThemeData(
                      primaryTypeBackgroundColor:
                          _validWechat ? context.color_grey3 : null,
                      primaryTypeHighlightColor:
                          _validWechat ? context.color_grey4 : null,
                    ),
                    child: DSButton(
                      text: _validWechat ? '解除认证' : '添加认证',
                      type: DSButtonType.primary,
                      size: DSButtonSize.large,
                      mainAxisSize: MainAxisSize.max,
                      onPress: controller.toggleBindWechat,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
