import 'package:com_weclubbing_vicpalm/routes/dynamic/models/dynamic_news_type_model_entity.dart';

dynamicNewsTypeModelEntityFromJson(
    DynamicNewsTypeModelEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? double.tryParse(json['sort'])
        : json['sort'].toDouble();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'];
  }
  return data;
}

Map<String, dynamic> dynamicNewsTypeModelEntityToJson(
    DynamicNewsTypeModelEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['type'] = entity.type;
  data['typeName'] = entity.typeName;
  data['sort'] = entity.sort;
  data['tagCode'] = entity.tagCode;
  return data;
}
