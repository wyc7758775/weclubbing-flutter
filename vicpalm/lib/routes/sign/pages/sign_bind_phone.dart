import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_bind_phone_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_bind_phone_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/widgets/footer.dart';
import 'package:com_weclubbing_vicpalm/widgets/auto_hide_keyboard/auto_hide_keyboard.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_bind_phone_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';

/// 新用户绑定手机页面
@GetXRouteGetPage(
  name: SignPageKeys.signBindPhone,
  binding: SignBindPhoneBinding,
)
class SignBindPhone extends GetView<SignBindPhoneController> {
  /// 构造
  const SignBindPhone({Key? key}) : super(key: key);

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: const DSNavBar(titleText: '绑定手机'),
      backgroundColor: CustomTheme.white,
      body: SafeArea(
        left: false,
        top: false,
        right: false,
        bottom: true,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: _buildContent()),
              const SignFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: const [
              DSText(
                type: DSTextType.title1,
                data: "绑定手机",
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: AutoHideKeyboard.multi(
              tag: SignPageKeys.signBindPhone,
              child: TextField(
                inputFormatters: [
                  DSTextInputMaskFormatter(mask: '[00000000000]'),
                ],
                autocorrect: false,
                enableSuggestions: false,
                scrollPadding: EdgeInsets.zero,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.symmetric(vertical: 16),
                  hintText: '请输入手机号码',
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: CustomTheme.gray, width: 0.5),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide:
                        BorderSide(color: CustomTheme.primary, width: 0.5),
                  ),
                ),
                buildCounter: (
                  BuildContext context, {
                  required int currentLength,
                  required int? maxLength,
                  required bool isFocused,
                }) =>
                    null,
                maxLength: 11,
                onChanged: _handlePhoneChange,
              ),
            ),
          ),
          Obx(
            () {
              final _textStyle =
                  CustomTheme.body.copyWith(color: CustomTheme.primary);
              return Padding(
                padding: const EdgeInsets.only(top: 20),
                child: AutoHideKeyboard.multi(
                  tag: SignPageKeys.signBindPhone,
                  child: TextField(
                    inputFormatters: [
                      DSTextInputMaskFormatter(mask: '[000000]'),
                    ],
                    autocorrect: false,
                    enableSuggestions: false,
                    scrollPadding: EdgeInsets.zero,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          DSButton(
                            disabled: controller.isCountDown,
                            onPress: _getSignInWechatBindPhoneCode,
                            type: DSButtonType.primary,
                            plain: true,
                            children: [
                              if (!controller.isCountDown)
                                DSText(data: '获取验证码', style: _textStyle)
                              else
                                Container(
                                  width: 24,
                                  alignment: Alignment.center,
                                  child: DSCountdown(
                                    duration: controller.countDownDuration,
                                    textStyle: _textStyle,
                                    onChange: (value) {},
                                    onFinished: controller.finishCountDown,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      hintText: '请输入验证码',
                      enabledBorder: const UnderlineInputBorder(
                        borderSide:
                            BorderSide(color: CustomTheme.gray, width: 0.5),
                      ),
                      focusedBorder: const UnderlineInputBorder(
                        borderSide:
                            BorderSide(color: CustomTheme.primary, width: 0.5),
                      ),
                    ),
                    buildCounter: (
                      BuildContext context, {
                      required int currentLength,
                      required int? maxLength,
                      required bool isFocused,
                    }) =>
                        null,
                    maxLength: 6,
                    onChanged: _handlePhoneCodeChange,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          Obx(
            () {
              final _disabled = !controller.signBindPhoneIsSendPhoneCode ||
                  controller.signBindPhone.isEmpty ||
                  controller.signBindPhoneCode.isEmpty;
              return Container(
                constraints: const BoxConstraints(maxWidth: 375),
                child: DSButton(
                  disabled: _disabled,
                  onPress: _validSignInWechatPhoneCaptcha,
                  type: DSButtonType.primary,
                  size: DSButtonSize.large,
                  mainAxisSize: MainAxisSize.max,
                  text: '确定',
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _handlePhoneChange(String v) => controller.signBindPhone = v;

  void _handlePhoneCodeChange(String v) => controller.signBindPhoneCode = v;

  void _getSignInWechatBindPhoneCode() {
    // DebounceHelper.debounce('getSignResetPasswordPhoneCode', () {
    controller.getSignInWechatBindPhoneCode();
    // }, wait: const Duration(seconds: 1));
  }

  void _validSignInWechatPhoneCaptcha() {
    // DebounceHelper.debounce('commitSignResetPassword', () {
    controller.validSignInWechatPhoneCode();
    // }, wait: const Duration(seconds: 1));
  }
}
