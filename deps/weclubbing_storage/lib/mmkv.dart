part of 'weclubbing_storage.dart';

/// 本地缓存
class MMKVStorage {
  /// 单例实例
  static MMKVStorage? _singleton;

  /// 单例
  factory MMKVStorage({String cryptKey = 'weclubbing_storage'}) {
    _singleton ??= MMKVStorage._(cryptKey);
    return _singleton!;
  }

  /// 构造
  MMKVStorage._(this.cryptKey) {
    // initInstance();
  }

  final String cryptKey;

  /// 是否测试环境
  bool get _isTest {
    return Platform.environment.containsKey('FLUTTER_TEST');
  }

  /// 本地缓存实例
  MMKV? _mmkv;

  /// 获取单例
  Future<void> initInstance() async {
    if (_isTest) {
      return;
    }
    if (_mmkv == null) {
      await MMKV.initialize();
    }
    _mmkv ??= MMKV.defaultMMKV(cryptKey: cryptKey);
  }

  /// 数量
  int getCount() {
    if (_isTest) {
      return 0;
    }
    return _mmkv!.count;
  }

  /// 大小
  int getActualSize() {
    if (_isTest) {
      return 0;
    }
    return _mmkv!.actualSize;
  }

  /// 大小
  int getTotalSize() {
    if (_isTest) {
      return 0;
    }
    return _mmkv!.totalSize;
  }

  /// 所有字段
  List<String> getAllKeys() {
    if (_isTest) {
      return [];
    }
    return _mmkv!.allKeys;
  }

  /// 字段大小
  int valueSize(String key, bool actualSize) {
    if (_isTest) {
      return 0;
    }
    return _mmkv!.valueSize(key, actualSize);
  }

  /// 字符串
  bool setString(String key, String value) {
    if (_isTest) {
      return true;
    }
    return _mmkv!.encodeString(key, value);
  }

  /// 字符串
  String? getString(String key) {
    if (_isTest) {
      return null;
    }
    return _mmkv!.decodeString(key);
  }

  /// 布尔
  bool setBool(String key, bool value) {
    if (_isTest) {
      return true;
    }
    return _mmkv!.encodeBool(key, value);
  }

  /// 布尔
  bool getBool(String key) {
    if (_isTest) {
      return true;
    }
    return _mmkv!.decodeBool(key);
  }

  /// 浮点数
  bool setDouble(String key, double value) {
    if (_isTest) {
      return true;
    }
    return _mmkv!.encodeDouble(key, value);
  }

  /// 浮点数
  double getDouble(String key) {
    if (_isTest) {
      return 0.0;
    }
    return _mmkv!.decodeDouble(key);
  }

  /// 整数
  bool setInt(String key, int value) {
    if (_isTest) {
      return true;
    }
    return _mmkv!.encodeInt(key, value);
  }

  /// 整数
  int getInt(String key) {
    if (_isTest) {
      return 0;
    }
    return _mmkv!.decodeInt(key);
  }

  /// 整数32
  bool setInt32(String key, int value) {
    if (_isTest) {
      return true;
    }
    return _mmkv!.encodeInt32(key, value);
  }

  /// 整数32
  int getInt32(String key) {
    if (_isTest) {
      return 0;
    }
    return _mmkv!.decodeInt32(key);
  }

  /// 字节
  bool setBytes(String key, MMBuffer? value) {
    if (_isTest) {
      return true;
    }
    return _mmkv!.encodeBytes(key, value);
  }

  /// 字节
  MMBuffer? getBytes(String key) {
    if (_isTest) {
      return null;
    }
    return _mmkv!.decodeBytes(key);
  }

  /// 是否包含
  bool containsKey(String key) {
    if (_isTest) {
      return true;
    }
    return _mmkv!.containsKey(key);
  }

  /// 删除
  void removeValue(String key) {
    if (_isTest) {
      return;
    }
    _mmkv!.removeValue(key);
  }

  /// 删除
  void removeValues(List<String> keys) {
    if (_isTest) {
      return;
    }
    _mmkv!.removeValues(keys);
  }

  /// 清除全部
  void clearAll() {
    if (_isTest) {
      return;
    }
    _mmkv!.clearAll();
  }

  /// 清除内存
  void clearMemoryCache() {
    if (_isTest) {
      return;
    }
    _mmkv!.clearMemoryCache();
  }

  /// 关闭连接
  void close() {
    if (_isTest) {
      return;
    }
    _mmkv!.close();
    _mmkv = null;
    _singleton = null;
  }
}
