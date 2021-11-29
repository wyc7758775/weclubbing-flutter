import 'package:com_weclubbing_vicpalm/routes/live/models/gift_info.dart';

giftInfoFromJson(GiftInfo data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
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
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['icon'] != null) {
    data.icon = json['icon'].toString();
  }
  if (json['template'] != null) {
    data.template = json['template'].toString();
  }
  if (json['statusStr'] != null) {
    data.statusStr = json['statusStr'].toString();
  }
  return data;
}

Map<String, dynamic> giftInfoToJson(GiftInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['status'] = entity.status;
  data['name'] = entity.name;
  data['price'] = entity.price;
  data['icon'] = entity.icon;
  data['template'] = entity.template;
  data['statusStr'] = entity.statusStr;
  return data;
}
