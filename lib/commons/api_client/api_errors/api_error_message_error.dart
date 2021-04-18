import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

part 'api_error_message_error.g.dart';

/// api 异常类
@JsonSerializable()
class ApiErrorMessageError implements DioError {
  /// 初始化
  ApiErrorMessageError({
    this.response,
    this.type = DioErrorType.other,
    this.errorMessage,
    this.error,
  }) : requestOptions = RequestOptions(path: 'ApiErrorMessageError');

  /// 请求参数
  @override
  @JsonKey(ignore: true)
  RequestOptions requestOptions;

  /// 返回参数
  @override
  @JsonKey(ignore: true)
  Response? response;

  /// 异常类型
  @override
  @JsonKey(ignore: true)
  DioErrorType type;

  /// 异常消息
  @JsonKey(name: 'error_message')
  final String? errorMessage;

  /// 异常
  @override
  @JsonKey(ignore: true)
  dynamic error;

  @override
  @JsonKey(ignore: true)
  StackTrace? stackTrace;

  /// 错误消息
  @override
  String get message => error?.toString() ?? "";

  /// 序列化
  factory ApiErrorMessageError.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorMessageErrorFromJson(json);
}
