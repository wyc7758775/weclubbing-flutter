import 'package:com_weclubbing_vicpalm/routes/home/models/get_advert_list_request_entity.dart';

getAdvertListRequestEntityFromJson(
    GetAdvertListRequestEntity data, Map<String, dynamic> json) {
  if (json['cityId'] != null) {
    data.cityId = json['cityId'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  return data;
}

Map<String, dynamic> getAdvertListRequestEntityToJson(
    GetAdvertListRequestEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['cityId'] = entity.cityId;
  data['channel'] = entity.channel;
  return data;
}
