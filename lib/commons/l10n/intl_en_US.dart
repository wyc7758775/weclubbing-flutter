import 'package:weclubbing/design_widgets/l10n/intl_en_US.dart';

import 'package:weclubbing/routes/app/l10n/intl_en_US.dart';
import 'package:weclubbing/routes/home/l10n/intl_en_US.dart';
import 'package:weclubbing/routes/sign/l10n/intl_en_US.dart';

/// 英语集合
final Map<String, String> enUSLocaleMap = {
  'back': "Back",
  'language': 'Language',
  'theme': 'Theme',
  'go_to_sign_in': 'SignIn',
  ...designWidgetsEnUSLocaleMap,
  ...appEnUSLocaleMap,
  ...homeEnUSLocaleMap,
  ...signEnUSLocaleMap
};
