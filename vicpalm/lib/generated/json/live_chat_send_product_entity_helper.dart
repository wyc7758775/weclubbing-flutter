import 'package:com_weclubbing_vicpalm/routes/live/models/live_chat_send_product_entity.dart';

liveChatSendProductEntityFromJson(
    LiveChatSendProductEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['imgUrl'] != null) {
    data.imgUrl = json['imgUrl'].toString();
  }
  if (json['maxPrice'] != null) {
    data.maxPrice = json['maxPrice'] is String
        ? int.tryParse(json['maxPrice'])
        : json['maxPrice'].toInt();
  }
  if (json['minPrice'] != null) {
    data.minPrice = json['minPrice'] is String
        ? int.tryParse(json['minPrice'])
        : json['minPrice'].toInt();
  }
  if (json['total'] != null) {
    data.total = json['total'] is String
        ? int.tryParse(json['total'])
        : json['total'].toInt();
  }
  if (json['totalNum'] != null) {
    data.totalNum = json['totalNum'] is String
        ? int.tryParse(json['totalNum'])
        : json['totalNum'].toInt();
  }
  return data;
}

Map<String, dynamic> liveChatSendProductEntityToJson(
    LiveChatSendProductEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['title'] = entity.title;
  data['imgUrl'] = entity.imgUrl;
  data['maxPrice'] = entity.maxPrice;
  data['minPrice'] = entity.minPrice;
  data['total'] = entity.total;
  data['totalNum'] = entity.totalNum;
  return data;
}
