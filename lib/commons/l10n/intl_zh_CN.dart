import 'package:weclubbing/design_widgets/l10n/intl_zh_CN.dart';

import 'package:weclubbing/routes/app/l10n/intl_zh_CN.dart';
import 'package:weclubbing/routes/home/l10n/intl_zh_CN.dart';
import 'package:weclubbing/routes/sign/l10n/intl_zh_CN.dart';

/// 中文简体集合
final Map<String, String> zhCNLocaleMap = {
  'back': "返回",
  'language': '语言',
  'theme': '主题',
  'go_to_sign_in': '去登录',
  ...designWidgetsZhCNLocaleMap,
  ...appZhCNLocaleMap,
  ...homeZhCNLocaleMap,
  ...signZhCNLocaleMap
};
