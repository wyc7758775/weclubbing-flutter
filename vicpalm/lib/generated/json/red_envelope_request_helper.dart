import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/red_envelope_request.dart';

redEnvelopeRequestFromJson(RedEnvelopeRequest data, Map<String, dynamic> json) {
  if (json['amount'] != null) {
    data.amount = json['amount'] is String
        ? int.tryParse(json['amount'])
        : json['amount'].toInt();
  }
  if (json['num'] != null) {
    data.num =
        json['num'] is String ? int.tryParse(json['num']) : json['num'].toInt();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['relationType'] != null) {
    data.relationType = json['relationType'].toString();
  }
  if (json['relationCode'] != null) {
    data.relationCode = json['relationCode'].toString();
  }
  if (json['frpCode'] != null) {
    data.frpCode = json['frpCode'].toString();
  }
  if (json['cover'] != null) {
    data.cover = json['cover'].toString();
  }
  if (json['attachedCode'] != null) {
    data.attachedCode = json['attachedCode'].toString();
  }
  if (json['attachedType'] != null) {
    data.attachedType = json['attachedType'].toString();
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
  if (json['fromUserName'] != null) {
    data.fromUserName = json['fromUserName'].toString();
  }
  if (json['fromUserImg'] != null) {
    data.fromUserImg = json['fromUserImg'].toString();
  }
  return data;
}

Map<String, dynamic> redEnvelopeRequestToJson(RedEnvelopeRequest entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['amount'] = entity.amount;
  data['num'] = entity.num;
  data['title'] = entity.title;
  data['relationType'] = entity.relationType;
  data['relationCode'] = entity.relationCode;
  data['frpCode'] = entity.frpCode;
  data['cover'] = entity.cover;
  data['attachedCode'] = entity.attachedCode;
  data['attachedType'] = entity.attachedType;
  data['openId'] = entity.openId;
  data['appId'] = entity.appId;
  data['channel'] = entity.channel;
  data['bankCard'] = entity.bankCard;
  data['fromUserName'] = entity.fromUserName;
  data['fromUserImg'] = entity.fromUserImg;
  return data;
}
