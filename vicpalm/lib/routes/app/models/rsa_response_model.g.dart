// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rsa_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RsaResponseModel _$RsaResponseModelFromJson(Map<String, dynamic> json) {
  return RsaResponseModel(
    result: json['result'] as bool?,
    resultCode: json['resultCode'] as String?,
    message: json['message'] as String?,
    data: json['data'] == null
        ? null
        : RsaModel.fromJson(json['data'] as Map<String, dynamic>?),
  );
}

Map<String, dynamic> _$RsaResponseModelToJson(RsaResponseModel instance) =>
    <String, dynamic>{
      'result': instance.result,
      'resultCode': instance.resultCode,
      'message': instance.message,
      'data': instance.data,
    };

RsaModel _$RsaModelFromJson(Map<String, dynamic> json) {
  return RsaModel(
    modulus: json['modulus'] as String?,
    exponent: json['exponent'] as String?,
  );
}

Map<String, dynamic> _$RsaModelToJson(RsaModel instance) => <String, dynamic>{
      'modulus': instance.modulus,
      'exponent': instance.exponent,
    };
