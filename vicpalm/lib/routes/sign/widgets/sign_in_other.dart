import 'package:com_weclubbing_vicpalm/routes/sign/widgets/sign_in_apple_button.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/widgets/sign_in_wechat_button.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 其它登录方式
class SignInOther extends StatelessWidget {
  /// 构造
  const SignInOther({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const DSText(
          type: DSTextType.title5,
          data: '其它登录方式',
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            SignInWechatButton(),
            SizedBox(width: 36),
            SignInAppleButton(),
          ],
        ),
      ],
    );
  }
}
