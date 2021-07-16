import 'package:json_annotation/json_annotation.dart';

part 'customer_address_response.g.dart';

///客户地址返回
@JsonSerializable()
class CustomerAddressResponse extends Object {
  ///id
  String id;

  ///状态
  int status;

  ///用户code
  String userCode;

  ///详细地址
  String address;

  ///省名
  String provinceName;

  ///省代号
  String provinceCode;

  ///城市名
  String cityName;

  ///城市代码
  String cityCode;

  ///地区名称
  String areaName;

  ///地区代码
  String areaCode;

  ///收货号码
  String phone;

  ///联系人
  String linkman;

  ///是默认值
  int isDefault;

  ///是默认枚举
  String isDefaultEnum;

  ///构造
  CustomerAddressResponse(
    this.id,
    this.status,
    this.userCode,
    this.address,
    this.provinceName,
    this.provinceCode,
    this.cityName,
    this.cityCode,
    this.areaName,
    this.areaCode,
    this.phone,
    this.linkman,
    this.isDefault,
    this.isDefaultEnum,
  );

  ///序列化
  factory CustomerAddressResponse.fromJson(Map<String, dynamic> srcJson) =>
      _$CustomerAddressResponseFromJson(srcJson);

  ///序列化
  Map<String, dynamic> toJson() => _$CustomerAddressResponseToJson(this);
}
