import 'package:com_weclubbing_vicpalm/routes/live/models/live_chat_send_red_envelope_entity.dart';

liveChatSendRedEnvelopeEntityFromJson(
    LiveChatSendRedEnvelopeEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['fromUserId'] != null) {
    data.fromUserId = json['fromUserId'].toString();
  }
  if (json['template'] != null) {
    data.template = json['template'].toString();
  }
  if (json['fromUserName'] != null) {
    data.fromUserName = json['fromUserName'].toString();
  }
  if (json['groupId'] != null) {
    data.groupId = json['groupId'].toString();
  }
  if (json['fromUserHeadimg'] != null) {
    data.fromUserHeadimg = json['fromUserHeadimg'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['giftPrice'] != null) {
    data.giftPrice = json['giftPrice'] is String
        ? int.tryParse(json['giftPrice'])
        : json['giftPrice'].toInt();
  }
  if (json['giftName'] != null) {
    data.giftName = json['giftName'].toString();
  }
  return data;
}

Map<String, dynamic> liveChatSendRedEnvelopeEntityToJson(
    LiveChatSendRedEnvelopeEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['fromUserId'] = entity.fromUserId;
  data['template'] = entity.template;
  data['fromUserName'] = entity.fromUserName;
  data['groupId'] = entity.groupId;
  data['fromUserHeadimg'] = entity.fromUserHeadimg;
  data['typeCode'] = entity.typeCode;
  data['giftPrice'] = entity.giftPrice;
  data['giftName'] = entity.giftName;
  return data;
}
