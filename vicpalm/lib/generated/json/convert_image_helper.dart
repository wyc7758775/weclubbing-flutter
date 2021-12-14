import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/convert_image.dart';

convertImageFromJson(ConvertImage data, Map<String, dynamic> json) {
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
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['srcUri'] != null) {
    data.srcUri = json['srcUri'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['desUri'] != null) {
    data.desUri = json['desUri'].toString();
  }
  return data;
}

Map<String, dynamic> convertImageToJson(ConvertImage entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['srcUri'] = entity.srcUri;
  data['type'] = entity.type;
  data['desUri'] = entity.desUri;
  return data;
}
