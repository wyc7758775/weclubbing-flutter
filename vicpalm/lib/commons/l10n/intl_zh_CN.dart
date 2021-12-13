// ignore_for_file: file_names

// import 'package:com_weclubbing_vicpalm/design_widgets/l10n/intl_zh_CN.dart';

import 'package:com_weclubbing_vicpalm/routes/app/l10n/intl_zh_CN.dart';
import 'package:com_weclubbing_vicpalm/routes/card/l10n/intl_zh_CN.dart';
import 'package:com_weclubbing_vicpalm/routes/home/l10n/intl_zh_CN.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/l10n/intl_zh_CN.dart';

/// 中文简体集合
final Map<String, String> zhCNLocaleMap = {
  'back': "返回",
  'language': '语言',
  'theme': '主题',
  'go_to_sign_in': '去登录',
  'loading': '加载中',

  /// api 错误消息
  'api_client_error': '客户端请求错误',
  'bad_network_error': '网络错误',
  'internal_server_error': '服务器错误',
  'unauthorized_error': '未登录认证错误',
  'json_decode_error': '数据错误',
  'unknown_error': '未知错误',
  'connect_timeout_error': '请求连接超时',
  'send_timeout_error': '请求发送超时',
  'receive_timeout_error': '请求接收超时',
  'response_error': '请求返回错误',
  'cancel_error': '请求取消错误',

  // ...designWidgetsZhCNLocaleMap,
  ...appZhCNLocaleMap,
  ...homeZhCNLocaleMap,
  ...signZhCNLocaleMap,
  ...cardZhCNLocaleMap,
};
