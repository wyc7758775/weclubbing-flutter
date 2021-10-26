import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///客户地址实体类
class CustomerAddress with JsonConvert<CustomerAddress> {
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
  int? isDefault=0;

  ///默认值枚举
  String? isDefaultEnum;
}
