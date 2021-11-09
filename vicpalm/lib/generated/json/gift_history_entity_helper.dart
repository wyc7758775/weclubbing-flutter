import 'package:com_weclubbing_vicpalm/routes/user/models/profit/gift_history_entity.dart';

giftHistoryEntityFromJson(GiftHistoryEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['fromUserId'] != null) {
    data.fromUserId = json['fromUserId'] is String
        ? int.tryParse(json['fromUserId'])
        : json['fromUserId'].toInt();
  }
  if (json['fromUserNickname'] != null) {
    data.fromUserNickname = json['fromUserNickname'].toString();
  }
  if (json['fromUserHeadimg'] != null) {
    data.fromUserHeadimg = json['fromUserHeadimg'].toString();
  }
  if (json['toUserId'] != null) {
    data.toUserId = json['toUserId'] is String
        ? int.tryParse(json['toUserId'])
        : json['toUserId'].toInt();
  }
  if (json['toUserNickname'] != null) {
    data.toUserNickname = json['toUserNickname'].toString();
  }
  if (json['toUserHeadimg'] != null) {
    data.toUserHeadimg = json['toUserHeadimg'].toString();
  }
  if (json['giftCode'] != null) {
    data.giftCode = json['giftCode'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['num'] != null) {
    data.num =
        json['num'] is String ? int.tryParse(json['num']) : json['num'].toInt();
  }
  if (json['icon'] != null) {
    data.icon = json['icon'].toString();
  }
  if (json['isReaded'] != null) {
    data.isReaded = json['isReaded'] is String
        ? int.tryParse(json['isReaded'])
        : json['isReaded'].toInt();
  }
  if (json['relationType'] != null) {
    data.relationType = json['relationType'].toString();
  }
  if (json['relationCode'] != null) {
    data.relationCode = json['relationCode'].toString();
  }
  if (json['cityId'] != null) {
    data.cityId = json['cityId'] is String
        ? int.tryParse(json['cityId'])
        : json['cityId'].toInt();
  }
  if (json['payModeName'] != null) {
    data.payModeName = json['payModeName'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> giftHistoryEntityToJson(GiftHistoryEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['fromUserId'] = entity.fromUserId;
  data['fromUserNickname'] = entity.fromUserNickname;
  data['fromUserHeadimg'] = entity.fromUserHeadimg;
  data['toUserId'] = entity.toUserId;
  data['toUserNickname'] = entity.toUserNickname;
  data['toUserHeadimg'] = entity.toUserHeadimg;
  data['giftCode'] = entity.giftCode;
  data['name'] = entity.name;
  data['price'] = entity.price;
  data['num'] = entity.num;
  data['icon'] = entity.icon;
  data['isReaded'] = entity.isReaded;
  data['relationType'] = entity.relationType;
  data['relationCode'] = entity.relationCode;
  data['cityId'] = entity.cityId;
  data['payModeName'] = entity.payModeName;
  data['url'] = entity.url;
  return data;
}
