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

/// 修改支付密码
@GetXRouteGetPage(
  name: SettingPageKeys.settingChangePayPassword,
  binding: SettingPasswordBinding,
)
class SettingChangePayPasswordPage extends GetView<SettingPasswordController> {
  /// 构造
  const SettingChangePayPasswordPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '支付设置'),
      body: DSPasswordInputTheme.merge(
        data: DSPasswordInputThemeData(
          borderColor: Colors.transparent,
          backgroundColor: context.color_white,
          cursorColor: context.color_primary,
        ),
        child: Obx(() {
          final _havePin = controller.userController.havePin;
          final _step = controller.changePayPasswordStep;
          final _showReset =
              _havePin && _step == SettingChangePayPasswordStep.checkPassword;
          String? _titleText;
          String? _descText;
          switch (_step) {
            case SettingChangePayPasswordStep.checkPassword:
              _titleText = '验证支付密码';
              _descText = '请输入当前支付密码以验证身份';
              break;
            case SettingChangePayPasswordStep.setPassword:
              _titleText = '设置新支付密码';
              _descText = '请输入6位数字支付密码';
              break;
            case SettingChangePayPasswordStep.setPassword2:
              _titleText = '设置新支付密码';
              _descText = '请再次输入6位数字支付密码';
              break;
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 80),
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Text(
                  _titleText,
                  style: context.t18.fw600,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Text(
                  _descText,
                  style: context.t14.color_grey3(context),
                ),
              ),
              if (_step == SettingChangePayPasswordStep.checkPassword)
                _wrapInput(
                  AutoHideKeyboard.multi(
                    tag: SettingPageKeys.settingChangePayPassword,
                    child: DSPasswordInput(
                      gutter: 10,
                      controller: controller.payPasswordController,
                      autoFocus: true,
                      inputFormatters: [
                        DSTextInputMaskFormatter(mask: '[000000]'),
                      ],
                      onChanged: controller.nextChangePayPasswordStep,
                    ),
                  ),
                ),
              if (_step == SettingChangePayPasswordStep.setPassword)
                _wrapInput(
                  AutoHideKeyboard.multi(
                    tag: SettingPageKeys.settingChangePayPassword,
                    child: DSPasswordInput(
                      gutter: 10,
                      controller: controller.newPayPasswordController,
                      autoFocus: true,
                      inputFormatters: [
                        DSTextInputMaskFormatter(mask: '[000000]'),
                      ],
                      onChanged: controller.nextChangePayPasswordStep,
                    ),
                  ),
                ),
              if (_step == SettingChangePayPasswordStep.setPassword2) ...[
                _wrapInput(
                  AutoHideKeyboard.multi(
                    tag: SettingPageKeys.settingChangePayPassword,
                    child: DSPasswordInput(
                      gutter: 10,
                      controller: controller.newPayPasswordController2,
                      autoFocus: true,
                      inputFormatters: [
                        DSTextInputMaskFormatter(mask: '[000000]'),
                      ],
                      onChanged: controller.nextChangePayPasswordStep,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: AutoHideKeyboard.multi(
                    tag: SettingPageKeys.settingChangePayPassword,
                    child: GestureDetector(
                      onTap: controller.resetNewPayPassword,
                      child: Text(
                        '重新输入',
                        style: context.t14.color_grey3(context),
                      ),
                    ),
                  ),
                ),
              ],
              if (_showReset)
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: GestureDetector(
                    onTap: () {
                      Get.toNamed<void>(
                          SettingPageKeys.settingResetPayPassword);
                    },
                    child: Text(
                      '忘记密码',
                      style: context.t14.color_grey3(context),
                    ),
                  ),
                ),
            ],
          );
        }),
      ),
    );
  }

  Widget _wrapInput(Widget child) {
    return Container(
      padding: const EdgeInsets.only(
        bottom: 24.0,
        left: 24.0,
        right: 24.0,
      ),
      constraints: const BoxConstraints(
        minWidth: 200,
        maxHeight: 300,
      ),
      child: child,
    );
  }
}
