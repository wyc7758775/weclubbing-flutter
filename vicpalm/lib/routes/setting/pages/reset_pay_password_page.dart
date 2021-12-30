import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/setting_password_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/auto_hide_keyboard/auto_hide_keyboard.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

/// 重置支付密码
@GetXRouteGetPage(
  name: SettingPageKeys.settingResetPayPassword,
  binding: SettingPasswordBinding,
)
class SettingResetPayPasswordPage extends GetView<SettingPasswordController> {
  /// 构造
  const SettingResetPayPasswordPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '重置支付密码'),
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
                            tag: SettingPageKeys.settingResetPayPassword,
                            child: Obx(() {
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
                                        disabled: controller.isCountDown,
                                        onPress: _getResetPayPasswordPhoneCode,
                                        type: DSButtonType.primary,
                                        plain: true,
                                        children: [
                                          if (!controller.isCountDown)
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
                                                duration: controller
                                                    .countDownDuration,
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
                  DSCell(
                    titleWidget: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 80,
                          child: Text(
                            '支付密码',
                            style: context.t16.fw500,
                          ),
                        ),
                        Expanded(
                          child: AutoHideKeyboard.multi(
                            tag: SettingPageKeys.settingResetPayPassword,
                            child: Obx(() {
                              return TextField(
                                inputFormatters: [
                                  DSTextInputMaskFormatter(mask: '[000000]'),
                                ],
                                obscureText:
                                    !controller.resetPayPasswordVisible,
                                autocorrect: false,
                                enableSuggestions: false,
                                scrollPadding: EdgeInsets.zero,
                                keyboardType: TextInputType.number,
                                textAlignVertical: TextAlignVertical.center,
                                decoration: InputDecoration(
                                  suffixIcon: DSTouchable(
                                    onPress: _toggleResetPayPasswordVisible,
                                    child: !controller.resetPayPasswordVisible
                                        ? DSIcon(
                                            icon: Icons.visibility_off_outlined,
                                            size: 20,
                                            color: context.color_grey3,
                                          )
                                        : DSIcon(
                                            icon: Icons.visibility_outlined,
                                            size: 20,
                                            color: context.color_grey3,
                                          ),
                                  ),
                                  contentPadding: EdgeInsets.zero,
                                  counterText: '',
                                  border: InputBorder.none,
                                  hintText: '请输入支付密码(6位数字)',
                                ),
                                maxLength: 6,
                                onChanged: _handlePasswordChange,
                              );
                            }),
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
                            '确认密码',
                            style: context.t16.fw500,
                          ),
                        ),
                        Expanded(
                          child: AutoHideKeyboard.multi(
                            tag: SettingPageKeys.settingResetPayPassword,
                            child: Obx(() {
                              return TextField(
                                inputFormatters: [
                                  DSTextInputMaskFormatter(mask: '[000000]'),
                                ],
                                obscureText:
                                    !controller.resetPayPassword2Visible,
                                autocorrect: false,
                                enableSuggestions: false,
                                scrollPadding: EdgeInsets.zero,
                                keyboardType: TextInputType.number,
                                textAlignVertical: TextAlignVertical.center,
                                decoration: InputDecoration(
                                  suffixIcon: DSTouchable(
                                    onPress: _toggleResetPayPassword2Visible,
                                    child: !controller.resetPayPassword2Visible
                                        ? DSIcon(
                                            icon: Icons.visibility_off_outlined,
                                            size: 20,
                                            color: context.color_grey3,
                                          )
                                        : DSIcon(
                                            icon: Icons.visibility_outlined,
                                            size: 20,
                                            color: context.color_grey3,
                                          ),
                                  ),
                                  contentPadding: EdgeInsets.zero,
                                  counterText: '',
                                  border: InputBorder.none,
                                  hintText: '请确认支付密码(6位数字)',
                                ),
                                maxLength: 6,
                                onChanged: _handlePassword2Change,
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
                          !controller.resetPayPasswordIsSendPhoneCode ||
                              controller.resetPayPasswordPhoneCode.isEmpty ||
                              controller.resetPayPassword.isEmpty ||
                              controller.resetPayPassword2.isEmpty;
                      return Container(
                        constraints: const BoxConstraints(maxWidth: 375),
                        child: DSButton(
                          disabled: _disabled,
                          onPress: _commitResetPayPassword,
                          type: DSButtonType.primary,
                          size: DSButtonSize.large,
                          mainAxisSize: MainAxisSize.max,
                          text: '重置密码',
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

  void _toggleResetPayPasswordVisible() {
    controller.resetPayPasswordVisible = !controller.resetPayPasswordVisible;
  }

  void _toggleResetPayPassword2Visible() {
    controller.resetPayPassword2Visible = !controller.resetPayPassword2Visible;
  }

  void _handlePhoneCodeChange(String v) {
    controller.resetPayPasswordPhoneCode = v;
  }

  void _handlePasswordChange(String v) {
    controller.resetPayPassword = v;
  }

  void _handlePassword2Change(String v) {
    controller.resetPayPassword2 = v;
  }

  void _getResetPayPasswordPhoneCode() {
    controller.getResetPayPasswordPhoneCode();
  }

  void _commitResetPayPassword() {
    controller.commitResetPayPassword();
  }
}
