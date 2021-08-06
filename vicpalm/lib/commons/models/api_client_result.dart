import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 公共请求结果
class ApiClientResult<DataType> {
  /// 构造
  const ApiClientResult({
    this.result = false,
    this.resultCode,
    this.message,
    this.data,
  });

  /// 是否成功
  final bool result;

  /// 代码
  final String? resultCode;

  /// 提示
  final String? message;

  /// 数据
  final DataType? data;

  /// 是否成功
  bool get success => result;

  /// 是否含有数据
  bool get hasData => data != null;

  /// 是否含有数据
  bool get isDataValid => success && hasData;

  /// 拷贝
  ApiClientResult<DataType> copyWith({
    bool? result,
    String? resultCode,
    String? message,
    DataType? data,
  }) =>
      ApiClientResult<DataType>(
        result: result ?? this.result,
        resultCode: resultCode ?? this.resultCode,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  /// 序列化
  factory ApiClientResult.fromJson(Map<String, dynamic>? json) {
    ApiClientResult<DataType> _result = ApiClientResult<DataType>();
    if (json == null) {
      return _result;
    }
    if (json['result'] != null) {
      _result = _result.copyWith(result: json['result'] as bool);
    }
    if (json['resultCode'] != null) {
      _result = _result.copyWith(resultCode: json['resultCode'] as String);
    }
    if (json['message'] != null) {
      _result = _result.copyWith(message: json['message'] as String);
    }
    if (json['data'] != null) {
      final _dataType = DataType.toString();
      final _isMap = _dataType == 'Map';
      final _isMapT = _dataType.startsWith('Map<');
      if (_isBaseType(json['data']) || _isMap || _isMapT) {
        if (_isMap) {
          _result = _result.copyWith(
              data: Map<String, dynamic>.from(
                  json['data'] as Map<String, dynamic>) as DataType);
        } else if (_isMapT) {
          final _tType =
              _dataType.replaceAll(' ', '').split(',').last.replaceAll('>', '');
          switch (_tType) {
            case 'int':
              _result = _result.copyWith(
                  data: Map<String, int>.from(
                      json['data'] as Map<String, dynamic>) as DataType);
              break;
            case 'double':
              _result = _result.copyWith(
                  data: Map<String, double>.from(
                      json['data'] as Map<String, dynamic>) as DataType);
              break;
            case 'bool':
              _result = _result.copyWith(
                  data: Map<String, bool>.from(
                      json['data'] as Map<String, dynamic>) as DataType);
              break;
            default:
              _result = _result.copyWith(
                  data: Map<String, dynamic>.from(
                      json['data'] as Map<String, dynamic>) as DataType);
              break;
          }
        } else {
          _result = _result.copyWith(data: json['data'] as DataType);
        }
      } else {
        _result = _result.copyWith(
          data: JsonConvert.fromJsonAsT<DataType>(json['data']),
        );
      }
    }
    return _result;
  }

  /// 序列化
  Map<String, dynamic> toJson() {
    final _result = <String, dynamic>{};
    _result['result'] = result;
    _result['resultCode'] = resultCode;
    _result['message'] = message;
    if (data != null) {
      if (_isBaseType(data) || data is Map) {
        _result['data'] = data;
      } else if (data is List && (data! as List).isNotEmpty) {
        _result['data'] = (data! as List)
            .map<Map<String, dynamic>>(
                (dynamic e) => e.toJson() as Map<String, dynamic>)
            .toList();
      } else {
        _result['data'] = (data as dynamic).toJson();
      }
    } else {
      _result['data'] = null;
    }
    return _result;
  }

  static bool _isBaseType(dynamic type) {
    return type is num || type is String || type is bool;
  }

  /// 获取缓存 data
  DataType? dataFromCache({String? cacheKey}) {
    return fromCache(cacheKey: cacheKey).data;
  }

  /// 获取缓存, 失败则返回原值
  ApiClientResult<DataType> fromCache({String? cacheKey}) {
    final _cacheKey = cacheKey ?? toString();
    try {
      // 从缓存获取
      final jsonString = _cacheKey.cacheKeyFromCache;
      // 序列化
      if (jsonString != null && jsonString != '') {
        return ApiClientResult<DataType>.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '$_cacheKey fromCache error',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return this;
  }

  /// 缓存本地, 返回是否成功
  bool toCache({String? cacheKey}) {
    final _cacheKey = cacheKey ?? toString();
    try {
      // 序列化
      final jsonString = json.encode(toJson());
      return _cacheKey.cacheKeyToCache(jsonString);
    } catch (error, stackTrace) {
      Logger().debug(
        '$_cacheKey toCache error',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 删除本地缓存, 返回是否成功
  bool removeCache({String? cacheKey}) {
    final _cacheKey = cacheKey ?? toString();
    return _cacheKey.cacheKeyRemoveCache;
  }
}
