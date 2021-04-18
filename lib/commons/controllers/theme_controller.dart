import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/models/theme_model.dart';
import 'package:weclubbing/commons/theme/theme.dart';

import 'package:weclubbing/constants/cache_keys.dart';

/// 控制器
class ThemeController extends GetxController {
  /// 本地缓存实例
  final SharedPreferences _sp;

  /// 初始化
  ThemeController(this._sp);

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    getAppThemeFromCache();
  }

  /// 主题
  final themeModel = ThemeModel(mode: CustomThemeMode.light).obs;

  /// 获取缓存的主题设置
  Future<ThemeModel> getAppThemeFromCache() async {
    /// 初始化模型
    ThemeModel? _data;
    try {
      /// 从缓存获取
      final jsonString = _sp.getString(CacheKeys.appThemeSetting);

      /// 序列化
      if (jsonString != null) {
        _data = ThemeModel.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
    } on Exception {
      ///
    }

    /// 有效判断
    if (_data == null || _data.mode == null) {
      /// 默认
      _data = ThemeModel();
    }

    /// 更新并返回
    themeModel(_data);
    return _data;
  }

  /// 缓存主题设置
  void cacheAppTheme(ThemeModel data) {
    _sp.setString(
      CacheKeys.appThemeSetting,
      json.encode(data.toJson()),
    );
  }

  /// 设置主题
  Future<void> setAppTheme(CustomThemeMode mode) async {
    final data = ThemeModel(mode: mode);

    /// 更新
    themeModel(data);

    /// 设置
    Get.changeTheme(data.customTheme.themeData);

    /// 缓存
    cacheAppTheme(data);
  }

  /// 刷新主题
  Future<void> flush() async {
    final data = ThemeModel(mode: themeModel.value!.mode);

    /// 更新
    themeModel(data);

    /// 设置
    Get.changeTheme(data.customTheme.themeData);
  }
}
