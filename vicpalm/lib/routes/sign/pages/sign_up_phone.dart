import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_up_phone_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_up_phone_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/widgets/check_agreement.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/widgets/footer.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/widgets/sign_in_other.dart';
import 'package:com_weclubbing_vicpalm/widgets/auto_hide_keyboard/auto_hide_keyboard.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_up_phone_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';

/// 手机注册页面
@GetXRouteGetPage(name: SignPageKeys.signUpPhone, binding: SignUpPhoneBinding)
class SignUpPhone extends GetView<SignUpPhoneController> {
  /// 构造
  const SignUpPhone({Key? key}) : super(key: key);

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: const DSNavBar(titleText: '用户注册'),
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
              const SignInOther(),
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
                data: "用户注册",
              ),
            ],
          ),
          Obx(
            () => Offstage(
              offstage: controller.signUpStep != 1,
              child: Padding(
                padding: const EdgeInsets.only(top: 20),
                child: AutoHideKeyboard.multi(
                  tag: SignPageKeys.signUpPhone,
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
                        borderSide:
                            BorderSide(color: CustomTheme.gray, width: 0.5),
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
            ),
          ),
          Obx(
            () {
              final _textStyle =
                  CustomTheme.body.copyWith(color: CustomTheme.primary);
              return Offstage(
                offstage: controller.signUpStep != 1,
                child: Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: AutoHideKeyboard.multi(
                    tag: SignPageKeys.signUpPhone,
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
                              onPress: _getSignUpPhoneCode,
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
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 16),
                        hintText: '请输入验证码',
                        enabledBorder: const UnderlineInputBorder(
                          borderSide:
                              BorderSide(color: CustomTheme.gray, width: 0.5),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: CustomTheme.primary, width: 0.5),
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
                ),
              );
            },
          ),
          Obx(
            () => Offstage(
              offstage: controller.signUpStep != 2,
              child: Padding(
                padding: const EdgeInsets.only(top: 20),
                child: AutoHideKeyboard.multi(
                  tag: SignPageKeys.signUpPhone,
                  child: TextField(
                    obscureText: !controller.signUpPasswordVisible,
                    autocorrect: false,
                    enableSuggestions: false,
                    scrollPadding: EdgeInsets.zero,
                    keyboardType: TextInputType.visiblePassword,
                    decoration: InputDecoration(
                      suffixIcon: DSTouchable(
                        onPress: _toggleSignInPasswordVisible,
                        child: !controller.signUpPasswordVisible
                            ? const DSIcon(
                                icon: Icons.visibility_off_outlined,
                                size: 20,
                                color: CustomTheme.gray,
                              )
                            : const DSIcon(
                                icon: Icons.visibility_outlined,
                                size: 20,
                                color: CustomTheme.gray,
                              ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      hintText: '请输入账号密码(6-18位字符)',
                      enabledBorder: const UnderlineInputBorder(
                        borderSide:
                            BorderSide(color: CustomTheme.gray, width: 0.5),
                      ),
                      focusedBorder: const UnderlineInputBorder(
                        borderSide:
                            BorderSide(color: CustomTheme.primary, width: 0.5),
                      ),
                    ),
                    onChanged: _handlePasswordChange,
                  ),
                ),
              ),
            ),
          ),
          Obx(
            () => Offstage(
              offstage: controller.signUpStep != 2,
              child: Padding(
                padding: const EdgeInsets.only(top: 20),
                child: AutoHideKeyboard.multi(
                  tag: SignPageKeys.signUpPhone,
                  child: TextField(
                    obscureText: !controller.signUpPassword2Visible,
                    autocorrect: false,
                    enableSuggestions: false,
                    scrollPadding: EdgeInsets.zero,
                    keyboardType: TextInputType.visiblePassword,
                    decoration: InputDecoration(
                      suffixIcon: DSTouchable(
                        onPress: _toggleSignInPassword2Visible,
                        child: !controller.signUpPassword2Visible
                            ? const DSIcon(
                                icon: Icons.visibility_off_outlined,
                                size: 20,
                                color: CustomTheme.gray,
                              )
                            : const DSIcon(
                                icon: Icons.visibility_outlined,
                                size: 20,
                                color: CustomTheme.gray,
                              ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      hintText: '请确认账号密码(6-18位字符)',
                      enabledBorder: const UnderlineInputBorder(
                        borderSide:
                            BorderSide(color: CustomTheme.gray, width: 0.5),
                      ),
                      focusedBorder: const UnderlineInputBorder(
                        borderSide:
                            BorderSide(color: CustomTheme.primary, width: 0.5),
                      ),
                    ),
                    onChanged: _handlePassword2Change,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Obx(
            () {
              String _text = '';
              bool _disabled = true;
              if (controller.signUpStep == 1) {
                _text = '下一步';
                _disabled = !controller.signUpIsSendPhoneCode ||
                    controller.signUpPhone.isEmpty ||
                    controller.signUpPhoneCode.isEmpty;
              } else {
                _text = '确定';
                _disabled = controller.signUpPassword.isEmpty ||
                    controller.signUpPassword2.isEmpty;
              }
              return Container(
                constraints: const BoxConstraints(maxWidth: 375),
                child: DSButton(
                  disabled: _disabled,
                  onPress: _signUpPhoneStep,
                  type: DSButtonType.primary,
                  size: DSButtonSize.large,
                  mainAxisSize: MainAxisSize.max,
                  text: _text,
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          const SignCheckAgreement(),
        ],
      ),
    );
  }

  void _toggleSignInPasswordVisible() {
    controller.signUpPasswordVisible = !controller.signUpPasswordVisible;
  }

  void _toggleSignInPassword2Visible() {
    controller.signUpPassword2Visible = !controller.signUpPassword2Visible;
  }

  void _handlePhoneChange(String v) => controller.signUpPhone = v;

  void _handlePhoneCodeChange(String v) => controller.signUpPhoneCode = v;

  void _handlePasswordChange(String v) => controller.signUpPassword = v;

  void _handlePassword2Change(String v) => controller.signUpPassword2 = v;

  void _getSignUpPhoneCode() {
    // DebounceHelper.debounce('getSignUpPhoneCode', () {
    controller.getSignUpPhoneCode();
    // }, wait: const Duration(seconds: 1));
  }

  void _signUpPhoneStep() {
    // DebounceHelper.debounce('signInPhone', () {
    controller.signUpPhoneStep();
    // }, wait: const Duration(seconds: 1));
  }
}
