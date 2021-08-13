import 'package:com_weclubbing_vicpalm/routes/home/models/get_advert_list_response_entity.dart';

getAdvertListResponseDataFromJson(
    GetAdvertListResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['citysName'] != null) {
    data.citysName = json['citysName'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['pageUrl'] != null) {
    data.pageUrl = json['pageUrl'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['pageType'] != null) {
    data.pageType = json['pageType'].toString();
  }
  if (json['color1'] != null) {
    data.color1 = json['color1'].toString();
  }
  if (json['color2'] != null) {
    data.color2 = json['color2'].toString();
  }
  if (json['pageParam'] != null) {
    data.pageParam = json['pageParam'].toString();
  }
  if (json['system'] != null) {
    data.system = json['system'].toString();
  }
  if (json['bgUrl'] != null) {
    data.bgUrl = json['bgUrl'].toString();
  }
  return data;
}

Map<String, dynamic> getAdvertListResponseDataToJson(
    GetAdvertListResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['status'] = entity.status;
  data['citysName'] = entity.citysName;
  data['title'] = entity.title;
  data['url'] = entity.url;
  data['pageUrl'] = entity.pageUrl;
  data['sort'] = entity.sort;
  data['channel'] = entity.channel;
  data['pageType'] = entity.pageType;
  data['color1'] = entity.color1;
  data['color2'] = entity.color2;
  data['pageParam'] = entity.pageParam;
  data['system'] = entity.system;
  data['bgUrl'] = entity.bgUrl;
  return data;
}
