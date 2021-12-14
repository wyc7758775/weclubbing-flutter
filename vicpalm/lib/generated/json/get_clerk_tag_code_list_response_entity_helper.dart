import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/get_clerk_tag_code_list_response_entity.dart';

getClerkTagCodeListResponseDataFromJson(
    GetClerkTagCodeListResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'];
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['fullNames'] != null) {
    data.fullNames = json['fullNames'];
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['icon'] != null) {
    data.icon = json['icon'];
  }
  if (json['icons'] != null) {
    data.icons = json['icons'];
  }
  if (json['needAudited'] != null) {
    data.needAudited = json['needAudited'] is String
        ? int.tryParse(json['needAudited'])
        : json['needAudited'].toInt();
  }
  if (json['isDefault'] != null) {
    data.isDefault = json['isDefault'] is String
        ? int.tryParse(json['isDefault'])
        : json['isDefault'].toInt();
  }
  if (json['template'] != null) {
    data.template = json['template'];
  }
  if (json['income'] != null) {
    data.income = json['income'] is String
        ? int.tryParse(json['income'])
        : json['income'].toInt();
  }
  if (json['outcome'] != null) {
    data.outcome = json['outcome'] is String
        ? int.tryParse(json['outcome'])
        : json['outcome'].toInt();
  }
  if (json['subs'] != null) {
    data.subs = json['subs'];
  }
  if (json['level'] != null) {
    data.level = json['level'] is String
        ? int.tryParse(json['level'])
        : json['level'].toInt();
  }
  return data;
}

Map<String, dynamic> getClerkTagCodeListResponseDataToJson(
    GetClerkTagCodeListResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['status'] = entity.status;
  data['name'] = entity.name;
  data['fullNames'] = entity.fullNames;
  data['sort'] = entity.sort;
  data['icon'] = entity.icon;
  data['icons'] = entity.icons;
  data['needAudited'] = entity.needAudited;
  data['isDefault'] = entity.isDefault;
  data['template'] = entity.template;
  data['income'] = entity.income;
  data['outcome'] = entity.outcome;
  data['subs'] = entity.subs;
  data['level'] = entity.level;
  return data;
}
