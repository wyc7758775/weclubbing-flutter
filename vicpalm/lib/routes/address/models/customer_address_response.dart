import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:json_annotation/json_annotation.dart';

part 'customer_address_response.g.dart';

///客户地址返回值
@JsonSerializable()
class CustomerAddressResponse extends Object {
  /// 返回是否成功
  bool? result;

  ///返回code
  String? resultCode;

  ///返回信息
  String? message;

  ///返回客户实体
  CustomerAddress? data;

  ///构造
  CustomerAddressResponse(
    // ignore: avoid_positional_boolean_parameters
    this.result,
    this.resultCode,
    this.message,
    this.data,
  );

  ///序列化
  factory CustomerAddressResponse.fromJson(Map<String, dynamic> srcJson) =>
      _$CustomerAddressResponseFromJson(srcJson);

  ///序列化
  Map<String, dynamic> toJson() => _$CustomerAddressResponseToJson(this);
}
