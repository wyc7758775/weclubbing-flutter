import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/l10n/l10n.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/language_model.dart';
import 'package:com_weclubbing_vicpalm/commons/storage/storage.dart';

import 'package:com_weclubbing_vicpalm/constants/cache_keys.dart';

/// 国际化控制器
class L10nController extends GetxController {
  /// 构造
  L10nController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    getAppLanguageFromCache();
  }

  /// 本地语言
  final language = const LanguageModel(
    languageCode: 'zh',
    scriptCode: 'Hans',
    countryCode: 'CN',
    locale: 'zh_CN',
  ).obs;

  /// 获取缓存的语言设置
  Future<LanguageModel> getAppLanguageFromCache() async {
    /// 初始化模型
    LanguageModel? _data;
    try {
      // 从缓存获取
      final jsonString =
          await Storage().getString(CacheKeys.appLanguageSetting);
      // 序列化
      if (jsonString != null) {
        _data = LanguageModel.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
    } catch (error) {
      Logger().verbose(error.toString());
    }
    // 有效判断
    if (_data == null ||
        _data.locale == null ||
        _data.languageCode == null ||
        _data.countryCode == null) {
      // 默认
      _data ??= getDefaultAppLanguage();
    }
    // 更新并返回
    language(_data);
    return _data;
  }

  /// 缓存语言设置
  void cacheAppLanguage(LanguageModel languageData) {
    try {
      Storage().setString(
        CacheKeys.appLanguageSetting,
        json.encode(languageData.toJson()),
      );
    } catch (error) {
      Logger().verbose(error.toString());
    }
  }

  /// 设置语言
  Future<void> setAppLanguage(LanguageModel data) async {
    // 更新
    language(data);
    // 设置本地语言
    Get.updateLocale(data.toLocale());
    // 缓存
    cacheAppLanguage(data);
  }
}
