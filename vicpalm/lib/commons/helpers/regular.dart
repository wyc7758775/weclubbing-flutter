/// 正则
class Regular {
  /// 验证手机号
  ///  r"^(?:\+?86)?1(?:3\d{3}|5[^4\D]\d{2}|8\d{3}|7(?:[235-8]\d{2}|4(?:0\d|1[0-2]|9\d))|9[0-35-9]\d{2}|66\d{2})\d{6}$"
  static bool isChinaPhoneLegal(String str) {
    ///大陆手机号码11位数，匹配格式：前三位固定格式+后8位任意数
    /// 此方法中前三位格式有：
    /// 13+任意数 * 15+除4的任意数 * 18+除1和4的任意数 * 17+除9的任意数 * 147
    return RegExp(
            '^((13[0-9])|(15[^4])|(166)|(17[0-8])|(18[0-9])|(16[0-9])|(19[8-9])|(147,145))\\d{8}\$')
        .hasMatch(str);
  }

  /// 邮箱验证
  static bool isEmail(String str) {
    return RegExp(r"^\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$")
        .hasMatch(str);
  }

  /// 验证url
  static bool isUrl(String value) {
    return RegExp(r"^((https|http|ftp|rtsp|mms)?:\/\/)[^\s]+").hasMatch(value);
  }

  /// 验证身份证
  static bool isIdCard(String value) {
    return RegExp(
            r"^[1-9]\d{7}((0\d)|(1[0-2]))(([0|1|2]\d)|3[0-1])\d{3}$|^[1-9]\d{5}[1-9]\d{3}((0\d)|(1[0-2]))(([0|1|2]\d)|3[0-1])\d{3}([0-9]|X)$")
        .hasMatch(value);
  }

  /// 验证中文
  static bool isChinese(String value) {
    return RegExp(r"[\u4e00-\u9fa5]").hasMatch(value);
  }

  /// 验证是否是6位数字
  static bool isSixNum(String value) {
    return RegExp(r"^\d{6}$").hasMatch(value);
  }

  /// 验证是否是数字
  static bool isNum(String value) {
    return RegExp(r"^[0-9]*$").hasMatch(value);
  }
}
