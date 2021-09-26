import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';

///客户地址返回值
class CustomerAddressResponse with JsonConvert<CustomerAddressResponse> {
  /// 返回是否成功
  bool? result;

  ///返回code
  String? resultCode;

  ///返回信息
  String? message;

  ///返回客户实体
  CustomerAddress? data;
}
