// part of 'weclubbing_storage.dart';

// /// 本地缓存
// class SPStorage {
//   /// 单例实例
//   static SPStorage? _singleton;

//   /// 单例
//   factory SPStorage() {
//     _singleton ??= SPStorage._();
//     return _singleton!;
//   }

//   /// 构造
//   SPStorage._() {
//     _getInstance();
//   }

//   /// 本地缓存实例
//   SharedPreferences? _sp;

//   /// 获取单例
//   Future<SharedPreferences> _getInstance() async {
//     _sp ??= await SharedPreferences.getInstance();
//     return _sp!;
//   }

//   /// 字符串
//   Future<bool> setString(String key, String value) async {
//     final instance = await _getInstance();
//     return instance.setString(key, value);
//   }

//   /// 字符串
//   Future<String?> getString(String key) async {
//     final instance = await _getInstance();
//     return instance.getString(key);
//   }

//   /// 布尔
//   Future<bool> setBool(String key, bool value) async {
//     final instance = await _getInstance();
//     return instance.setBool(key, value);
//   }

//   /// 布尔
//   Future<bool?> getBool(String key) async {
//     final instance = await _getInstance();
//     return instance.getBool(key);
//   }

//   /// 浮点数
//   Future<bool> setDouble(String key, double value) async {
//     final instance = await _getInstance();
//     return instance.setDouble(key, value);
//   }

//   /// 浮点数
//   Future<double?> getDouble(String key) async {
//     final instance = await _getInstance();
//     return instance.getDouble(key);
//   }

//   /// 整数
//   Future<bool> setInt(String key, int value) async {
//     final instance = await _getInstance();
//     return instance.setInt(key, value);
//   }

//   /// 整数
//   Future<int?> getInt(String key) async {
//     final instance = await _getInstance();
//     return instance.getInt(key);
//   }

//   /// 是否包含
//   Future<bool> containsKey(String key) async {
//     final instance = await _getInstance();
//     return instance.containsKey(key);
//   }

//   /// 删除
//   Future<bool> remove(String key) async {
//     final instance = await _getInstance();
//     return instance.remove(key);
//   }

//   /// 清除
//   Future<bool> clear(String key) async {
//     final instance = await _getInstance();
//     return instance.clear();
//   }
// }
