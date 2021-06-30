import 'package:json_annotation/json_annotation.dart';

part 'rsa_response_model.g.dart';

/// rsa 请求结果
@JsonSerializable()
class RsaResponseModel {
  /// 是否成功
  bool? result;

  /// 是否成功代码
  String? resultCode;

  /// 提示消息
  String? message;

  /// 数据
  RsaModel? data;

  /// 初始化
  RsaResponseModel({
    this.result,
    this.resultCode,
    this.message,
    this.data,
  });

  /// 序列化
  factory RsaResponseModel.fromJson(Map<String, dynamic>? json) =>
      json != null ? _$RsaResponseModelFromJson(json) : RsaResponseModel();

  /// 序列化
  Map<String, dynamic> toJson() => _$RsaResponseModelToJson(this);
}

/// 数据模型
@JsonSerializable()
class RsaModel {
  /// rsa 数据
  String? modulus;

  /// rsa 说明
  String? exponent;

  /// 初始化
  RsaModel({
    this.modulus,
    this.exponent,
  });

  /// 序列化
  factory RsaModel.fromJson(Map<String, dynamic>? json) =>
      json != null ? _$RsaModelFromJson(json) : RsaModel();

  /// 序列化
  Map<String, dynamic> toJson() => _$RsaModelToJson(this);
}
