import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/gift_request.dart';

giftRequestFromJson(GiftRequest data, Map<String, dynamic> json) {
  if (json['frpCode'] != null) {
    data.frpCode = json['frpCode'].toString();
  }
  if (json['giftCode'] != null) {
    data.giftCode = json['giftCode'].toString();
  }
  if (json['num'] != null) {
    data.num =
        json['num'] is String ? int.tryParse(json['num']) : json['num'].toInt();
  }
  if (json['relationCode'] != null) {
    data.relationCode = json['relationCode'].toString();
  }
  if (json['openId'] != null) {
    data.openId = json['openId'].toString();
  }
  if (json['appId'] != null) {
    data.appId = json['appId'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['bankCard'] != null) {
    data.bankCard = json['bankCard'].toString();
  }
  return data;
}

Map<String, dynamic> giftRequestToJson(GiftRequest entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['frpCode'] = entity.frpCode;
  data['giftCode'] = entity.giftCode;
  data['num'] = entity.num;
  data['relationCode'] = entity.relationCode;
  data['openId'] = entity.openId;
  data['appId'] = entity.appId;
  data['channel'] = entity.channel;
  data['bankCard'] = entity.bankCard;
  return data;
}
