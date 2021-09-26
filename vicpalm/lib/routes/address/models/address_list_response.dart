import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';

///用户列表返回值
class AddressListResponse with JsonConvert<AddressListResponse> {
  /// 返回是否成功
  bool? result;

  ///返回code
  String? resultCode;

  ///返回信息
  String? message;

  ///返回客户实体列表
  List<CustomerAddress>? data;
}
