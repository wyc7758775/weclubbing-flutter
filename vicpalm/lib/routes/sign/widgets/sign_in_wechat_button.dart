import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// 其它登录方式-微信
class SignInWechatButton extends GetView<SignController> {
  /// 构造
  const SignInWechatButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: _signInWechat,
      child: const DSIcon(
        icon: Iconfont.iconGroupChat,
        size: 36,
        color: CustomTheme.black,
      ),
    );
  }

  void _signInWechat() {
    DebounceHelper.debounce('signInWechat', () {
      controller.signInWechat();
    }, wait: const Duration(seconds: 1));
  }
}
