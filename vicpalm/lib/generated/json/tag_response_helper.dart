import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';

tagResponseFromJson(TagResponse data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'].toString();
  }
  if (json['isSelect'] != null) {
    data.isSelect = json['isSelect'];
  }
  return data;
}

Map<String, dynamic> tagResponseToJson(TagResponse entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['merchantCode'] = entity.merchantCode;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['type'] = entity.type;
  data['sort'] = entity.sort;
  data['typeName'] = entity.typeName;
  data['isSelect'] = entity.isSelect;
  return data;
}
