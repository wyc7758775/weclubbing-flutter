import 'package:com_weclubbing_vicpalm/routes/address/models/address_list_response.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';

addressListResponseFromJson(
    AddressListResponse data, Map<String, dynamic> json) {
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
    data.data = (json['data'] as List)
        .map((v) => CustomerAddress().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> addressListResponseToJson(AddressListResponse entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data?.map((v) => v.toJson())?.toList();
  return data;
}
