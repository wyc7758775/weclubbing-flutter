import 'package:weclubbing/design_widgets/l10n/intl_zh_CN.dart';

import 'package:weclubbing/routes/design_widget_example/l10n/intl_zh_CN.dart';
import 'package:weclubbing/routes/app/l10n/intl_zh_CN.dart';
import 'package:weclubbing/routes/home/l10n/intl_zh_CN.dart';
import 'package:weclubbing/routes/sign/l10n/intl_zh_CN.dart';

/// 中文简体集合
final Map<String, String> zhCNLocaleMap = {
  'back': "返回",
  'language': '语言',
  'theme': '主题',
  'go_to_sign_in': '去登录',

  /// api 错误消息
  'request_bad_network_Error': '网络错误',
  'response_data_error': '数据错误',
  'response_internal_server_error': '服务器错误',
  'response_unauthorized_error': '未登录认证错误',
  'unknown_error': '未知错误',

  ...designWidgetsZhCNLocaleMap,
  ...designWidgetExampleZhCNLocaleMap,
  ...appZhCNLocaleMap,
  ...homeZhCNLocaleMap,
  ...signZhCNLocaleMap
};
