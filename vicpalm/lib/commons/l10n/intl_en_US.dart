// ignore_for_file: file_names

// import 'package:com_weclubbing_vicpalm/design_widgets/l10n/intl_en_US.dart';

import 'package:com_weclubbing_vicpalm/routes/app/l10n/intl_en_US.dart';
import 'package:com_weclubbing_vicpalm/routes/home/l10n/intl_en_US.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/l10n/intl_en_US.dart';

/// 英语集合
final Map<String, String> enUSLocaleMap = {
  'back': "Back",
  'language': 'Language',
  'theme': 'Theme',
  'go_to_sign_in': 'SignIn',

  /// api 错误消息
  'request_bad_network_Error': 'Bad Network Error',
  'response_data_error': 'Data Error',
  'response_internal_server_error': 'Internal Server Error',
  'response_unauthorized_error': 'Unauthorized Error',
  'unknown_error': 'Unknown Error',

  // ...designWidgetsEnUSLocaleMap,
  ...appEnUSLocaleMap,
  ...homeEnUSLocaleMap,
  ...signEnUSLocaleMap
};
