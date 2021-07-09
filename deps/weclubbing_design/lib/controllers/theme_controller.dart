// ignore_for_file: avoid_print

// import 'dart:convert';

import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../constants/cache_keys.dart';
import '../models/theme_model.dart';
// import '../theme/theme.dart';

/// 主题控制器
class ThemeController extends GetxController {
  /// 构造
  ThemeController();

  /// 本地缓存实例
  // late SharedPreferences _sp;

  /// 初始化
  @override
  void onInit() {
    init();
    super.onInit();
  }

  /// 初始化
  Future<void> init() async {
    // _sp = await SharedPreferences.getInstance();
    // getAppThemeFromCache();
  }

  /// 本地主题
  final themeModel = ThemeModel().obs;

  /// 获取缓存的主题设置
// Future<ThemeModel> getAppThemeFromCache() async {
//   // 初始化模型
//   ThemeModel? _data;
//   try {
//     // 从缓存获取
//     final jsonString = _sp.getString(CacheKeys.themeSetting);
//     // 序列化
//     if (jsonString != null) {
//       _data = ThemeModel.fromJson(
//         json.decode(jsonString) as Map<String, dynamic>,
//       );
//     }
//   } catch (error) {
//     print(error);
//   }
//   // 有效判断
//   if (_data == null || _data.mode == null) {
//     // 默认
//     _data = ThemeModel();
//   }
//   // 更新并返回
//   themeModel(_data);
//   return _data;
// }
//
// /// 缓存主题设置
// void cacheAppTheme(ThemeModel data) {
//   try {
//     _sp.setString(
//       CacheKeys.themeSetting,
//       json.encode(data.toJson()),
//     );
//   } catch (error) {
//     print(error);
//   }
// }
//
// /// 设置主题
// Future<void> setAppTheme(CustomThemeMode mode) async {
//   final data = ThemeModel(mode: mode);
//   // 更新
//   themeModel(data);
//   // 设置本地主题
//   Get.changeTheme(data.customTheme.themeData);
//   // 缓存
//   cacheAppTheme(data);
// }
//
// /// 刷新主题
// Future<void> flush() async {
//   final data = ThemeModel(mode: themeModel.value.mode);
//   // 更新
//   themeModel(data);
//   // 设置
//   Get.changeTheme(data.customTheme.themeData);
// }
}
