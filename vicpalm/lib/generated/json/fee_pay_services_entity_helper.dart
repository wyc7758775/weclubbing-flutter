import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';

feePayServicesEntityFromJson(
    FeePayServicesEntity data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['ticketCode'] != null) {
    data.ticketCode = json['ticketCode'].toString();
  }
  return data;
}

Map<String, dynamic> feePayServicesEntityToJson(FeePayServicesEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['ticketCode'] = entity.ticketCode;
  return data;
}
