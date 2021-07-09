import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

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
    ApiClientResult<DataType> result = ApiClientResult<DataType>();
    if (json != null) {
      if (json['result'] != null) {
        result = result.copyWith(result: json['result'] as bool);
      }
      if (json['resultCode'] != null) {
        result = result.copyWith(resultCode: json['resultCode'] as String?);
      }
      if (json['message'] != null) {
        result = result.copyWith(message: json['message'] as String?);
      }
      if (json['data'] != null) {
        result = result.copyWith(
            data: JsonConvert.fromJsonAsT<DataType>(json['data']));
      }
    }
    return result;
  }

  /// 序列化
  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    result['result'] = result;
    result['resultCode'] = resultCode;
    result['message'] = message;
    if (data != null) {
      result['data'] = JsonConvert<DataType>().toJson();
    } else {
      result['data'] = null;
    }
    return result;
  }
}
