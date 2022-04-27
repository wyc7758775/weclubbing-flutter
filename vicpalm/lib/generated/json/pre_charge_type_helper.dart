import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/pre_charge_type.dart';

preChargeTypeFromJson(PreChargeType data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['value'] != null) {
    data.value = json['value'].toString();
  }
  return data;
}

Map<String, dynamic> preChargeTypeToJson(PreChargeType entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['value'] = entity.value;
  return data;
}
