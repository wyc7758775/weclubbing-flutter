import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:json_annotation/json_annotation.dart';

part 'address_list_response.g.dart';

///用户列表返回值
@JsonSerializable()
class AddressListResponse extends Object {
  /// 返回是否成功
  bool? result;

  ///返回code
  String? resultCode;

  ///返回信息
  String? message;

  ///返回客户实体列表
  List<CustomerAddress> data;

  ///构造
  AddressListResponse(
    // ignore: avoid_positional_boolean_parameters
    this.result,
    this.resultCode,
    this.message,
    this.data,
  );

  factory AddressListResponse.fromJson(Map<String, dynamic> srcJson) =>
      _$AddressListResponseFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AddressListResponseToJson(this);
}
