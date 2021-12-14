/// 扩展 [Map]
extension AliyunPushMapExtension on Map {
  /// [Map] 转 [bool]
  bool boolValue(String key) {
    final dynamic _value = this[key];
    if (_value == null) {
      return false;
    } else if (_value is bool) {
      return _value;
    } else if (_value is num) {
      return _value != 0;
    } else if (_value is String) {
      return _value.toString().isNotEmpty;
    } else {
      return true;
    }
  }

  /// [Map] 转 [String]
  String? stringValue(String key) {
    final dynamic _value = this[key];
    if (_value == null) {
      return null;
    } else {
      return _value.toString();
    }
  }

  /// [Map] 转 [int]
  int? intValue(String key) {
    final dynamic _value = this[key];
    if (_value == null) {
      return null;
    } else if (_value is bool) {
      return _value ? 1 : 0;
    } else if (_value is num) {
      return _value.toInt();
    } else if (_value is String) {
      try {
        return int.tryParse(_value);
      } catch (_) {
        return null;
      }
    } else {
      try {
        return int.tryParse(_value.toString());
      } catch (_) {
        return null;
      }
    }
  }

  /// [Map] 转 [double]
  double? doubleValue(String key) {
    final dynamic _value = this[key];
    if (_value == null) {
      return null;
    } else if (_value is bool) {
      return _value ? 1.0 : 0.0;
    } else if (_value is num) {
      return _value.toDouble();
    } else if (_value is String) {
      try {
        return double.tryParse(_value);
      } catch (_) {
        return null;
      }
    } else {
      try {
        return double.tryParse(_value.toString());
      } catch (_) {
        return null;
      }
    }
  }

  /// [Map] 转 [Map]
  Map<K, V>? mapValue<K, V>(String key) {
    final dynamic _value = this[key];
    if (_value == null) {
      return null;
    } else if (_value is Map) {
      return _value.cast<K, V>();
    }
  }
}
