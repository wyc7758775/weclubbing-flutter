import 'package:com_weclubbing_vicpalm/routes/app/models/get_config_response_entity.dart';

getConfigResponseDataFromJson(
    GetConfigResponseData data, Map<String, dynamic> json) {
  if (json['collect_merchant'] != null) {
    data.collectMerchant = json['collect_merchant'].toString();
  }
  if (json['apple_event_hidden'] != null) {
    data.appleEventHidden = json['apple_event_hidden'].toString();
  }
  if (json['gift_hidden'] != null) {
    data.giftHidden = json['gift_hidden'].toString();
  }
  return data;
}

Map<String, dynamic> getConfigResponseDataToJson(GetConfigResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['collect_merchant'] = entity.collectMerchant;
  data['apple_event_hidden'] = entity.appleEventHidden;
  data['gift_hidden'] = entity.giftHidden;
  return data;
}
