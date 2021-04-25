// ignore_for_file: avoid_positional_boolean_parameters
import 'package:shared_preferences/shared_preferences.dart';

/// 本地缓存
class Storage {
  /// 单例
  factory Storage() {
    _singleton ??= Storage._();
    return _singleton!;
  }

  /// 单例
  static Storage? _singleton;

  /// 构造
  Storage._();

  /// 本地缓存实例
  SharedPreferences? _sp;

  /// 获取单例
  Future<SharedPreferences> _getInstance() async {
    _sp ??= await SharedPreferences.getInstance();
    return _sp!;
  }

  /// 缓存字符串列表
  Future<bool> setStringList(String key, List<String> value) async {
    final instance = await _getInstance();
    return instance.setStringList(key, value);
  }

  /// 缓存字符串
  Future<bool> setString(String key, String value) async {
    final instance = await _getInstance();
    return instance.setString(key, value);
  }

  /// 缓存布尔
  Future<bool> setBool(String key, bool value) async {
    final instance = await _getInstance();
    return instance.setBool(key, value);
  }

  /// 缓存浮点数
  Future<bool> setDouble(String key, double value) async {
    final instance = await _getInstance();
    return instance.setDouble(key, value);
  }

  /// 缓存整数
  Future<bool> setInt(String key, int value) async {
    final instance = await _getInstance();
    return instance.setInt(key, value);
  }

  /// 缓存字符串列表
  Future<List<String>?> getStringList(String key) async {
    final instance = await _getInstance();
    return instance.getStringList(key);
  }

  /// 缓存字符串
  Future<String?> getString(String key) async {
    final instance = await _getInstance();
    return instance.getString(key);
  }

  /// 缓存布尔
  Future<bool?> getBool(String key) async {
    final instance = await _getInstance();
    return instance.getBool(key);
  }

  /// 缓存浮点数
  Future<double?> getDouble(String key) async {
    final instance = await _getInstance();
    return instance.getDouble(key);
  }

  /// 缓存整数
  Future<int?> getInt(String key) async {
    final instance = await _getInstance();
    return instance.getInt(key);
  }

  /// 删除缓存
  Future<bool> remove(String key) async {
    final instance = await _getInstance();
    return instance.remove(key);
  }
}
