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
    return true;
  }
}
