// ignore_for_file: file_names

// import 'package:com_weclubbing_vicpalm/design_widgets/l10n/intl_en_US.dart';

import 'package:com_weclubbing_vicpalm/routes/app/l10n/intl_en_US.dart';
import 'package:com_weclubbing_vicpalm/routes/card/l10n/intl_en_US.dart';
import 'package:com_weclubbing_vicpalm/routes/home/l10n/intl_en_US.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/l10n/intl_en_US.dart';

/// 英语集合
final Map<String, String> enUSLocaleMap = {
  'back': "Back",
  'language': 'Language',
  'theme': 'Theme',
  'go_to_sign_in': 'SignIn',
  'loading': 'Loading',

  /// api 错误消息
  'api_client_error': 'Request Error',
  'bad_network_error': 'Bad Network Error',
  'internal_server_error': 'Internal Server Error',
  'unauthorized_error': 'Unauthorized Error',
  'unknown_error': 'Unknown Error',
  'json_decode_error': 'Data Error',
  'connect_timeout_error': 'Connect Timeout Error',
  'send_timeout_error': 'Send Timeout Error',
  'receive_timeout_error': 'Receive Timeout Error',
  'response_error': 'Response Error',
  'cancel_error': 'Cancel Error',

  // ...designWidgetsEnUSLocaleMap,
  ...appEnUSLocaleMap,
  ...homeEnUSLocaleMap,
  ...signEnUSLocaleMap,
  ...cardEnUSLocaleMap,
};
