import 'package:weclubbing_design/weclubbing_design.dart';

/// 公共混合工具
mixin SignMixinUtil {
  /// 填写手机是否正确
  bool checkPhone(String input) {
    if (input.isEmpty) {
      DSToast.show(text: '手机号码为空');
      return false;
    } else if (input.length != 11) {
      DSToast.show(text: '手机号码错误');
      return false;
    } else if (!RegExp(r"1[0-9]\d{9}$").hasMatch(input)) {
      DSToast.show(text: '手机号码错误');
      return false;
    }
    return true;
  }

  /// 填写密码是否正确
  bool checkPassword(String password) {
    if (password.isEmpty) {
      DSToast.show(text: '密码不能为空');
      return false;
    }
    if (password.length < 6) {
      DSToast.show(text: '密码至少6位');
      return false;
    }
    if (password.length > 16) {
      DSToast.show(text: '密码至多16位');
      return false;
    }
    return true;
  }

  /// 填写手机验证码是否正确
  bool checkPhoneCode(String code) {
    if (code.isEmpty) {
      DSToast.show(text: '验证码为空');
      return false;
    } else if (!RegExp(r"\d{6}$").hasMatch(code)) {
      DSToast.show(text: '请输入6位数字验证码');
      return false;
    }
    return true;
  }
}
