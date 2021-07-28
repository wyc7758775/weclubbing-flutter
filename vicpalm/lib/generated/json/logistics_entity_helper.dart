import 'package:com_weclubbing_vicpalm/routes/order/models/logistics_entity.dart';

logisticsEntityFromJson(LogisticsEntity data, Map<String, dynamic> json) {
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
  if (json['num'] != null) {
    data.num = json['num'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'].toString();
  }
  if (json['msg'] != null) {
    data.msg = json['msg'].toString();
  }
  if (json['list'] != null) {
    data.xList =
        (json['list'] as List).map((v) => LogisticsList().fromJson(v)).toList();
  }
  if (json['com'] != null) {
    data.com = json['com'].toString();
  }
  if (json['apiSuccess'] != null) {
    data.apiSuccess = json['apiSuccess'];
  }
  if (json['comName'] != null) {
    data.comName = json['comName'].toString();
  }
  return data;
}

Map<String, dynamic> logisticsEntityToJson(LogisticsEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['num'] = entity.num;
  data['status'] = entity.status;
  data['msg'] = entity.msg;
  data['list'] = entity.xList.map((v) => v.toJson()).toList();
  data['com'] = entity.com;
  data['apiSuccess'] = entity.apiSuccess;
  data['comName'] = entity.comName;
  return data;
}

logisticsListFromJson(LogisticsList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['infoId'] != null) {
    data.infoId = json['infoId'].toString();
  }
  if (json['time'] != null) {
    data.time = json['time'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  return data;
}

Map<String, dynamic> logisticsListToJson(LogisticsList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['infoId'] = entity.infoId;
  data['time'] = entity.time;
  data['description'] = entity.description;
  return data;
}
