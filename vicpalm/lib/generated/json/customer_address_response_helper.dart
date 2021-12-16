import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address_response.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';

customerAddressResponseFromJson(
    CustomerAddressResponse data, Map<String, dynamic> json) {
  if (json['result'] != null) {
    data.result = json['result'];
  }
  if (json['resultCode'] != null) {
    data.resultCode = json['resultCode'].toString();
  }
  if (json['message'] != null) {
    data.message = json['message'].toString();
  }
  if (json['data'] != null) {
    data.data = CustomerAddress().fromJson(json['data']);
  }
  return data;
}

Map<String, dynamic> customerAddressResponseToJson(
    CustomerAddressResponse entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data?.toJson();
  return data;
}
