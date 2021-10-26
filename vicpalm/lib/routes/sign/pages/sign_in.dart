import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/widgets/check_agreement.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/widgets/footer.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/sign/bindings/sign_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';

/// 登录界面
@GetXRouteGetPage(name: SignPageKeys.signIn, binding: SignBinding)
class SignInPage extends GetView<SignController> {
  /// 构造
  const SignInPage({Key? key}) : super(key: key);

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(titleText: '登录'),
      backgroundColor: CustomTheme.white,
      body: SafeArea(
        left: false,
        top: false,
        right: false,
        bottom: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: DSImage.asset(
                    'assets/images/sign/sign_logo.png',
                    width: 104,
                    height: 104,
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        constraints: const BoxConstraints(maxWidth: 375),
                        child: DSButton(
                          type: DSButtonType.primary,
                          size: DSButtonSize.large,
                          mainAxisSize: MainAxisSize.max,
                          onPress: _signInWechat,
                          children: [
                            const DSIcon(
                              icon: Iconfont.iconGroupChat,
                              size: 20,
                              color: CustomTheme.white,
                            ),
                            const SizedBox(width: 4),
                            DSText(
                              data: '微信登录',
                              style: CustomTheme.title3
                                  .copyWith(color: CustomTheme.white),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      const SignCheckAgreement(),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                DSTouchable(
                  onPress: _gotoSignInPhone,
                  child: const DSText(
                    data: '手机登录',
                    type: DSTextType.title4,
                  ),
                ),
                const SignFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _signInWechat() {
    DebounceHelper.debounce('signInWechat', () {
      controller.signInWechat();
    }, wait: const Duration(seconds: 1));
  }

  void _gotoSignInPhone() {
    Get.toNamed<void>(SignPageKeys.signInPhone);
  }
}
