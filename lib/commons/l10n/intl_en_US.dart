import 'package:weclubbing/design_widgets/l10n/intl_en_US.dart';

import 'package:weclubbing/routes/design_widget_example/l10n/intl_en_US.dart';
import 'package:weclubbing/routes/app/l10n/intl_en_US.dart';
import 'package:weclubbing/routes/home/l10n/intl_en_US.dart';
import 'package:weclubbing/routes/sign/l10n/intl_en_US.dart';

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

  ...designWidgetsEnUSLocaleMap,
  ...designWidgetExampleEnUSLocaleMap,
  ...appEnUSLocaleMap,
  ...homeEnUSLocaleMap,
  ...signEnUSLocaleMap
};
