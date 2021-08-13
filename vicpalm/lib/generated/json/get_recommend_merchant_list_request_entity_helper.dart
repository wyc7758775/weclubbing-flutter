import 'package:com_weclubbing_vicpalm/routes/home/models/get_recommend_merchant_list_request_entity.dart';

getRecommendMerchantListRequestEntityFromJson(
    GetRecommendMerchantListRequestEntity data, Map<String, dynamic> json) {
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['recommendType'] != null) {
    data.recommendType = json['recommendType'].toString();
  }
  if (json['skip'] != null) {
    data.skip = json['skip'] is String
        ? int.tryParse(json['skip'])
        : json['skip'].toInt();
  }
  if (json['limit'] != null) {
    data.limit = json['limit'] is String
        ? int.tryParse(json['limit'])
        : json['limit'].toInt();
  }
  return data;
}

Map<String, dynamic> getRecommendMerchantListRequestEntityToJson(
    GetRecommendMerchantListRequestEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['type'] = entity.type;
  data['recommendType'] = entity.recommendType;
  data['skip'] = entity.skip;
  data['limit'] = entity.limit;
  return data;
}
