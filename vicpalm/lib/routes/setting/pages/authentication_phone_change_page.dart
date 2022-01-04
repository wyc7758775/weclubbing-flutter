import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/authentication_center_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/auto_hide_keyboard/auto_hide_keyboard.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: SettingPageKeys.settingAuthenticationPhoneChange,
  binding: SettingAuthenticationCenterBinding,
)
class SettingAuthenticationPhoneChangePage
    extends GetView<SettingAuthenticationCenterController> {
  ///
  const SettingAuthenticationPhoneChangePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '手机认证'),
      body: DSCellTheme.merge(
        data: const DSCellThemeData(
          padding: EdgeInsets.only(top: 4, bottom: 4, right: 12),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 16),
              DSCellGroup(
                children: [
                  DSCell(
                    border: false,
                    title: '认证手机号',
                    value: controller.userController.userInfo.phone ?? '',
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DSCellGroup(
                children: [
                  DSCell(
                    border: false,
                    titleWidget: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 80,
                          child: Text(
                            '手机号',
                            style: context.t16.fw500,
                          ),
                        ),
                        Expanded(
                          child: AutoHideKeyboard.multi(
                            tag: SettingPageKeys
                                .settingAuthenticationPhoneChange,
                            child: TextField(
                              inputFormatters: [
                                DSTextInputMaskFormatter(mask: '[00000000000]'),
                              ],
                              autocorrect: false,
                              enableSuggestions: false,
                              scrollPadding: EdgeInsets.zero,
                              keyboardType: TextInputType.number,
                              // textAlignVertical: TextAlignVertical.center,
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                counterText: '',
                                border: InputBorder.none,
                                hintText: '请输入手机号',
                              ),
                              maxLength: 11,
                              onChanged: _handlePhoneChange,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  DSCell(
                    border: false,
                    titleWidget: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 80,
                          child: Text(
                            '验证码',
                            style: context.t16.fw500,
                          ),
                        ),
                        Expanded(
                          child: AutoHideKeyboard.multi(
                            tag: SettingPageKeys
                                .settingAuthenticationPhoneChange,
                            child: Obx(() {
                              final _isCountDown = controller.isCountDown;
                              final _countDownDuration =
                                  controller.countDownDuration;
                              return TextField(
                                inputFormatters: [
                                  DSTextInputMaskFormatter(mask: '[000000]'),
                                ],
                                autocorrect: false,
                                enableSuggestions: false,
                                scrollPadding: EdgeInsets.zero,
                                keyboardType: TextInputType.number,
                                textAlignVertical: TextAlignVertical.center,
                                decoration: InputDecoration(
                                  suffixIcon: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      DSButton(
                                        disabled: _isCountDown,
                                        onPress: _getChangePhoneCode,
                                        type: DSButtonType.primary,
                                        plain: true,
                                        children: [
                                          if (!_isCountDown)
                                            Text(
                                              '获取验证码',
                                              style: context.t14
                                                  .color_primary(context),
                                            )
                                          else
                                            Container(
                                              width: 24,
                                              alignment: Alignment.center,
                                              child: DSCountdown(
                                                duration: _countDownDuration,
                                                textStyle: context.t14,
                                                onChange: (value) {},
                                                onFinished:
                                                    controller.finishCountDown,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  contentPadding: EdgeInsets.zero,
                                  counterText: '',
                                  border: InputBorder.none,
                                  hintText: '请输入验证码',
                                ),
                                maxLength: 6,
                                onChanged: _handlePhoneCodeChange,
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              DSButtonTheme.merge(
                data: DSButtonThemeData(
                  disabledBackgroundColor: context.color_grey4,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Obx(
                    () {
                      final _disabled =
                          !controller.changePhoneIsSendPhoneCode ||
                              controller.changePhoneCode.isEmpty;
                      return Container(
                        constraints: const BoxConstraints(maxWidth: 375),
                        child: DSButton(
                          disabled: _disabled,
                          onPress: _commitChangePhone,
                          type: DSButtonType.primary,
                          size: DSButtonSize.large,
                          mainAxisSize: MainAxisSize.max,
                          text: '手机认证',
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handlePhoneChange(String v) {
    controller.changePhone = v;
  }

  void _handlePhoneCodeChange(String v) {
    controller.changePhoneCode = v;
  }

  void _getChangePhoneCode() {
    controller.getChangePhoneCode();
  }

  void _commitChangePhone() {
    DSDialog.show(
      titleText: '注销账号',
      messageText: '是否确定注销账号，注销不可逆，请谨慎操作',
      onConfirm: controller.commitChangePhone,
    );
  }
}
