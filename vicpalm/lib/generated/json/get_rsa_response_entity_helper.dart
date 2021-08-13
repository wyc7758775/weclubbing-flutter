import 'package:com_weclubbing_vicpalm/routes/app/models/get_rsa_response_entity.dart';

getRsaResponseDataFromJson(GetRsaResponseData data, Map<String, dynamic> json) {
  if (json['modulus'] != null) {
    data.modulus = json['modulus'].toString();
  }
  if (json['exponent'] != null) {
    data.exponent = json['exponent'].toString();
  }
  return data;
}

Map<String, dynamic> getRsaResponseDataToJson(GetRsaResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modulus'] = entity.modulus;
  data['exponent'] = entity.exponent;
  return data;
}
