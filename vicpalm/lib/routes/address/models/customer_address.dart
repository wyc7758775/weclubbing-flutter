import 'package:json_annotation/json_annotation.dart';

part 'customer_address.g.dart';

///客户地址实体类
@JsonSerializable()
class CustomerAddress extends Object {
  ///id
  String? id;

  ///状态
  int? status;

  ///用户code
  String? userCode;

  ///详细地址
  String? address;

  ///省明
  String? provinceName;

  ///省代号
  String? provinceCode;

  ///城市名
  String? cityName;

  ///城市代号
  String? cityCode;

  ///地区名
  String? areaName;

  ///地区代号
  String? areaCode;

  ///客户手机
  String? phone;

  ///联络员（收件人）
  String? linkman;

  ///是默认值
  int? isDefault;

  ///默认值枚举
  String? isDefaultEnum;

  ///构造
  CustomerAddress(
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
  factory CustomerAddress.fromJson(Map<String, dynamic> srcJson) =>
      _$CustomerAddressFromJson(srcJson);

  ///序列化
  Map<String, dynamic> toJson() => _$CustomerAddressToJson(this);
}
