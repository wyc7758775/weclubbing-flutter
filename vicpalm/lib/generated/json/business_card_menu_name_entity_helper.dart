import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_card_menu_name_entity.dart';

businessCardMenuNameEntityFromJson(
    BusinessCardMenuNameEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['value'] != null) {
    data.value = json['value'].toString();
  }
  return data;
}

Map<String, dynamic> businessCardMenuNameEntityToJson(
    BusinessCardMenuNameEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['type'] = entity.type;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['value'] = entity.value;
  return data;
}
