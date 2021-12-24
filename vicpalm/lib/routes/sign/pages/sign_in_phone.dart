import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/widgets/check_agreement.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/widgets/footer.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/widgets/sign_in_other.dart';
import 'package:com_weclubbing_vicpalm/widgets/auto_hide_keyboard/auto_hide_keyboard.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';

/// 手机登录页面
@GetXRouteGetPage(name: SignPageKeys.signInPhone, binding: SignBinding)
class SignInPhonePage extends GetView<SignController> {
  ///
  const SignInPhonePage({Key? key}) : super(key: key);

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: const DSNavBar(titleText: '手机登录'),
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
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 24),
                  child: DSText(
                    type: DSTextType.title1,
                    data: "手机登录",
                  ),
                ),
              ),
            ],
          ),
          AutoHideKeyboard.multi(
            tag: SignPageKeys.signInPhone,
            child: TextField(
              inputFormatters: [
                DSTextInputMaskFormatter(mask: '[00000000000]'),
              ],
              autofocus: true,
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
          const SizedBox(height: 20),
          AutoHideKeyboard.multi(
            tag: SignPageKeys.signInPhone,
            child: Obx(
              () => TextField(
                obscureText: !controller.signInPasswordVisible,
                autocorrect: false,
                enableSuggestions: false,
                scrollPadding: EdgeInsets.zero,
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  suffixIcon: DSTouchable(
                    onPress: _toggleSignInPasswordVisible,
                    child: !controller.signInPasswordVisible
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
                    borderSide: BorderSide(color: CustomTheme.gray, width: 0.5),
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
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              DSTouchable(
                onPress: _gotoSignResetPassword,
                child: DSText(
                  style: TextStyle(
                    color: DSColors.color_858C96,
                    fontSize: CustomTheme.fontSize13,
                  ),
                  data: '忘记密码？',
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            constraints: const BoxConstraints(maxWidth: 375),
            child: DSButton(
              onPress: _signInPhone,
              type: DSButtonType.primary,
              size: DSButtonSize.large,
              mainAxisSize: MainAxisSize.max,
              text: '登录',
            ),
          ),
          const SizedBox(height: 20),
          const SignCheckAgreement(),
          const SizedBox(height: 32),
          DSTouchable(
            onPress: _gotoSignUpPhone,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const DSText(data: '没有账户？'),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: DSText(
                    style:
                        CustomTheme.body.copyWith(color: CustomTheme.primary),
                    data: '立即注册',
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _toggleSignInPasswordVisible() {
    controller.signInPasswordVisible = !controller.signInPasswordVisible;
  }

  void _handlePhoneChange(String v) => controller.signInPhone = v;

  void _handlePasswordChange(String v) => controller.signInPassword = v;

  void _gotoSignUpPhone() {
    Get.toNamed<void>(SignPageKeys.signUpPhone);
  }

  void _gotoSignResetPassword() {
    Get.toNamed<void>(SignPageKeys.signResetPassword);
  }

  void _signInPhone() {
    // DebounceHelper.debounce('signInPhone', () {
    controller.signInPhonePassword();
    // }, wait: const Duration(seconds: 1));
  }
}
