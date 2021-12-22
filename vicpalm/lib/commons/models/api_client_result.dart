import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart' as get_x;
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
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

  /// 合并
  ApiClientResult<DataType> merge(ApiClientResult<DataType>? other) =>
      other != null
          ? copyWith(
              result: other.result,
              resultCode: other.resultCode,
              message: other.message,
              data: other.data,
            )
          : this;

  /// 序列化
  factory ApiClientResult.fromJson(Map<String, dynamic>? json) {
    ApiClientResult<DataType> _result = ApiClientResult<DataType>();
    // 空返回
    if (json == null) {
      return _result;
    }
    // 是否成功
    if (json['result'] != null) {
      _result = _result.copyWith(result: json['result'] as bool);
    }
    // 代码
    if (json['resultCode'] != null) {
      _result = _result.copyWith(resultCode: json['resultCode'] as String);
    }
    // 提示
    if (json['message'] != null) {
      _result = _result.copyWith(message: json['message'] as String);
    }
    // 解析数据
    if (json['data'] != null) {
      // 因使用 is 关键字判断动态类型不准确，这里先转换为字符串再判断相应类型
      final _dataType = DataType.toString();

      // [dynamic] 类型
      if (_dataType == 'dynamic') {
        return _result.copyWith(data: json['data'] as DataType);
      }

      // [void] 类型
      if (_dataType == 'dynamic' || _dataType == 'void') {
        return _result;
      }

      // 是否 Map 类型
      final _isMap = _dataType == 'Map';
      // Map<T, V> 类型
      final _isMapT = _dataType.startsWith('Map<');
      // 是否基础类型并且Map类型
      if (_isBaseType(json['data']) || _isMap || _isMapT) {
        // 是否 Map 类型
        if (_isMap) {
          _result = _result.copyWith(
              data: Map<String, dynamic>.from(
                  json['data'] as Map<String, dynamic>) as DataType);
        }
        // Map<T, V> 类型
        else if (_isMapT) {
          // Map<T, V> 类型中，V 的类型字符串
          final _vType =
              _dataType.replaceAll(' ', '').split(',').last.replaceAll('>', '');
          switch (_vType) {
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
            case 'String':
              _result = _result.copyWith(
                  data: Map<String, String>.from(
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
        // List<V> 类型
        final _isListT = _dataType.startsWith('List<');
        // 常用 List<V> 类型解析
        if (_isListT) {
          // List<V>类型中，V 的类型字符串
          final _vType = _dataType
              .replaceAll(' ', '')
              .replaceFirst('List<', '')
              .split(',')
              .last
              .replaceAll('>', '');
          switch (_vType) {
            case 'int':
              _result = _result.copyWith(
                  data: List<int>.from(json['data'] as List<dynamic>)
                      as DataType);
              break;
            case 'double':
              _result = _result.copyWith(
                  data: List<double>.from(json['data'] as List<dynamic>)
                      as DataType);
              break;
            case 'String':
              _result = _result.copyWith(
                  data: List<String>.from(json['data'] as List<dynamic>)
                      as DataType);
              break;
            case 'bool':
              _result = _result.copyWith(
                  data: List<bool>.from(json['data'] as List<dynamic>)
                      as DataType);
              break;
          }
          if (_vType.startsWith('Map<')) {
            return _result.copyWith(
                data: List<Map<String, dynamic>>.from(
                    json['data'] as List<dynamic>) as DataType);
          }
        }
        // 非基础类型，则为自定义类型解析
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

  /// 是否基础类型，[num]&([int]&[double])&[String]&[bool]
  static bool _isBaseType(dynamic type) {
    return type is num ||
        type is int ||
        type is double ||
        type is String ||
        type is bool;
  }

  /// 获取缓存 data
  ///
  /// 参数
  ///
  /// [cacheKey] - [String] : 缓存键
  /// [shouldAddUserIdPrefix] - [bool] : 是否添加用户id前缀
  ///
  /// 结果
  ///
  /// [data] - [DataType] : 结果
  ///
  DataType? dataFromCache({
    required String cacheKey,
    bool shouldAddUserIdPrefix = false,
  }) {
    return fromCache(cacheKey: cacheKey).data;
  }

  /// 获取缓存, 失败则返回原值
  ///
  /// 参数
  ///
  /// [cacheKey] - [String] : 缓存键
  /// [shouldAddUserIdPrefix] - [bool] : 是否添加用户id前缀
  ///
  /// 结果
  ///
  /// [data] - [ApiClientResult] - [DataType] : 结果
  ///
  ApiClientResult<DataType> fromCache({
    required String cacheKey,
    bool shouldAddUserIdPrefix = false,
  }) {
    final _cacheKey = _cacheKeyWrapper(
      cacheKey: cacheKey,
      shouldAddUserIdPrefix: shouldAddUserIdPrefix,
    );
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
  ///
  /// 参数
  ///
  /// [cacheKey] - [String] : 缓存键
  /// [shouldAddUserIdPrefix] - [bool] : 是否添加用户id前缀
  ///
  /// 结果
  ///
  /// [bool] : 是否成功
  ///
  bool toCache({
    required String cacheKey,
    bool shouldAddUserIdPrefix = false,
  }) {
    final _cacheKey = _cacheKeyWrapper(
      cacheKey: cacheKey,
      shouldAddUserIdPrefix: shouldAddUserIdPrefix,
    );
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
  ///
  /// 参数
  ///
  /// [cacheKey] - [String] : 缓存键
  /// [shouldAddUserIdPrefix] - [bool] : 是否添加用户id前缀
  ///
  /// 结果
  ///
  /// [bool] : 是否成功
  ///
  bool removeCache({
    required String cacheKey,
    bool shouldAddUserIdPrefix = false,
  }) {
    final _cacheKey = _cacheKeyWrapper(
      cacheKey: cacheKey,
      shouldAddUserIdPrefix: shouldAddUserIdPrefix,
    );
    return _cacheKey.cacheKeyRemoveCache;
  }

  /// 缓存键
  ///
  /// 参数
  ///
  /// [cacheKey] - [String] : 缓存键
  /// [shouldAddUserIdPrefix] - [bool] : 是否添加用户id前缀
  ///
  /// 结果
  ///
  /// [String] : 缓存键
  ///
  String _cacheKeyWrapper({
    required String cacheKey,
    bool shouldAddUserIdPrefix = false,
  }) {
    if (shouldAddUserIdPrefix) {
      final _isSignRegistered = get_x.Get.isRegistered<SignController>();
      SignController? _signController;
      if (_isSignRegistered) {
        _signController = get_x.Get.find<SignController>();
      }
      // 若已登录，添加用户id缓存键前缀
      if (_signController != null &&
          _signController.isSignIn &&
          _signController.userId != null) {
        return 'user_${_signController.userId}_$cacheKey';
      }
    }
    return cacheKey;
  }
}
