import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/controller/setting_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/auto_hide_keyboard/auto_hide_keyboard.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

/// 注销账户
@GetXRouteGetPage(
  name: SettingPageKeys.settingDeleteAccountAction,
  binding: SettingBinding,
)
class SettingDeleteAccountActionPage extends GetView<SettingController> {
  /// 构造
  const SettingDeleteAccountActionPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '注销账户'),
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
                    title: '注销的账户',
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
                                        onPress: _getDeleteAccountPhoneCode,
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
                          !controller.deletePhoneIsSendPhoneCode ||
                              controller.deletePhoneCode.isEmpty;
                      return Container(
                        constraints: const BoxConstraints(maxWidth: 375),
                        child: DSButton(
                          disabled: _disabled,
                          onPress: _commitDeleteAccount,
                          type: DSButtonType.primary,
                          size: DSButtonSize.large,
                          mainAxisSize: MainAxisSize.max,
                          text: '注销账户',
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

  void _handlePhoneCodeChange(String v) {
    controller.deletePhoneCode = v;
  }

  void _getDeleteAccountPhoneCode() {
    controller.getDeleteAccountPhoneCode();
  }

  void _commitDeleteAccount() {
    DSDialog.show(
      titleText: '注销账号',
      messageText: '是否确定注销账号，注销不可逆，请谨慎操作',
      onConfirm: controller.commitDeleteAccount,
    );
  }
}
