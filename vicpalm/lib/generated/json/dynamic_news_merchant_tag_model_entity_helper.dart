import 'package:com_weclubbing_vicpalm/routes/dynamic/models/dynamic_news_merchant_tag_model_entity.dart';

dynamicNewsMerchantTagModelEntityFromJson(
    DynamicNewsMerchantTagModelEntity data, Map<String, dynamic> json) {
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
  return data;
}

Map<String, dynamic> dynamicNewsMerchantTagModelEntityToJson(
    DynamicNewsMerchantTagModelEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['merchantCode'] = entity.merchantCode;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  return data;
}
