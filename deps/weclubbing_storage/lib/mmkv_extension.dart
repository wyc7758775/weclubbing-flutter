part of 'weclubbing_storage.dart';

/// 缓存 String 扩展
/// T 仅支持 String int double bool
extension StorageExtensionString on String {

  /// 获取缓存, 若缓存为空，则设置并返回默认值
  String cacheKeyFromCacheOrCacheDefaultValue(String value) {
    String? _v = this.cacheKeyFromCache;
    if (_v == null) {
      return this.cacheKeyToCacheWithValue(value);
    }
    return _v;
  }

  /// 缓存本地, 返回缓存
  String cacheKeyToCacheWithValue(String value) {
    this.cacheKeyToCache(value);
    return value;
  }

  /// 获取缓存
  String? get cacheKeyFromCache {
    if (this != '') {
      try {
        return MMKVStorage().getString(this);
      } catch (error) {
        debugPrint(
            'StorageExtensionString cacheKeyFromCache $this error: ${error
                .toString()}');
      }
    }
  }

  /// 缓存本地, 返回是否成功
  bool cacheKeyToCache(String value) {
    if (this != '') {
      try {
        return value.toCache(this);
      } catch (error) {
        debugPrint(
            'StorageExtensionString cacheKeyToCache $this error: ${error
                .toString()}');
      }
    }
    return false;
  }

  /// 删除本地缓存, 返回是否成功
  bool get cacheKeyRemoveCache {
    if (this != '') {
      try {
        MMKVStorage().removeValue(this);
        return true;
      } catch (error) {
        debugPrint(
            'StorageExtensionString cacheKeyRemoveCache $this error: ${error
                .toString()}');
      }
    }
    return false;
  }

  /// 获取缓存, 失败则返回原值
  String fromCache(String cacheKey) {
    try {
      return MMKVStorage().getString(cacheKey) ?? this;
    } catch (error) {
      debugPrint(
          'StorageExtensionString fromCache $cacheKey error: ${error
              .toString()}');
    }
    return this;
  }

  /// 缓存本地, 返回是否成功
  bool toCache(String cacheKey) {
    try {
      return MMKVStorage().setString(cacheKey, this);
    } catch (error) {
      debugPrint(
          'StorageExtensionString toCache $cacheKey error: ${error
              .toString()}');
    }
    return false;
  }
}

/// 缓存 int 扩展
extension StorageExtensionInt on int {
  /// 获取缓存, 失败则返回原值
  int fromCache(String cacheKey) {
    try {
      return MMKVStorage().getInt(cacheKey);
    } catch (error) {
      debugPrint(
          'StorageExtensionInt fromCache $cacheKey error: ${error.toString()}');
    }
    return this;
  }

  /// 缓存本地, 返回是否成功
  bool toCache(String cacheKey) {
    try {
      return MMKVStorage().setInt(cacheKey, this);
    } catch (error) {
      debugPrint(
          'StorageExtensionInt toCache $cacheKey error: ${error.toString()}');
    }
    return false;
  }
}

/// 缓存 double 扩展
extension StorageExtensionDouble on double {
  /// 获取缓存, 失败则返回原值
  double fromCache(String cacheKey) {
    try {
      return MMKVStorage().getDouble(cacheKey);
    } catch (error) {
      debugPrint(
          'StorageExtensionDouble fromCache $cacheKey error: ${error
              .toString()}');
    }
    return this;
  }

  /// 缓存本地, 返回是否成功
  bool toCache(String cacheKey) {
    try {
      return MMKVStorage().setDouble(cacheKey, this);
    } catch (error) {
      debugPrint(
          'StorageExtensionDouble toCache $cacheKey error: ${error
              .toString()}');
    }
    return false;
  }
}

/// 缓存 double 扩展
extension StorageExtensionBool on bool {
  /// 获取缓存, 失败则返回原值
  bool fromCache(String cacheKey) {
    try {
      return MMKVStorage().getBool(cacheKey);
    } catch (error) {
      debugPrint(
          'StorageExtensionBool fromCache $cacheKey error: ${error
              .toString()}');
    }
    return this;
  }

  /// 缓存本地, 返回是否成功
  bool toCache(String cacheKey) {
    try {
      return MMKVStorage().setBool(cacheKey, this);
    } catch (error) {
      debugPrint(
          'StorageExtensionBool toCache $cacheKey error: ${error.toString()}');
    }
    return false;
  }
}
