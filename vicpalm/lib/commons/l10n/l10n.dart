import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/l10n/intl_en_US.dart' as en_us;
import 'package:com_weclubbing_vicpalm/commons/l10n/intl_zh_CN.dart' as zh_cn;
import 'package:com_weclubbing_vicpalm/commons/models/language_model.dart';

/// 国际化
class L10NTranslations extends Translations {
  /// 支持的语言种类(https://api.flutter.dev/flutter/flutter_localizations/GlobalMaterialLocalizations-class.html)
  @override
  Map<String, Map<String, String>> get keys => {
        'zh_CN': zh_cn.zhCNLocaleMap,
        'en_US': en_us.enUSLocaleMap,
      };

  /// 支持的语言
  final List<LanguageModel> supports = [
    const LanguageModel(
      languageCode: 'zh',
      scriptCode: 'Hans',
      countryCode: 'CN',
      locale: 'zh_CN',
    ),
    const LanguageModel(
      languageCode: 'en',
      scriptCode: '',
      countryCode: 'US',
      locale: 'en_US',
    ),
  ];
}

/// 获取默认语言
LanguageModel getDefaultAppLanguage() {
  return const LanguageModel(
    languageCode: 'zh',
    scriptCode: 'Hans',
    countryCode: 'CN',
    locale: 'zh_CN',
  );
}
