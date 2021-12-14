import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_details_info_entity.dart';

customerDetailsInfoEntityFromJson(
    CustomerDetailsInfoEntity data, Map<String, dynamic> json) {
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['customerId'] != null) {
    data.customerId = json['customerId'].toString();
  }
  if (json['customer'] != null) {
    data.customer = json['customer'].toString();
  }
  if (json['customerHeadimg'] != null) {
    data.customerHeadimg = json['customerHeadimg'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? int.tryParse(json['time'])
        : json['time'].toInt();
  }
  if (json['keyPoint'] != null) {
    data.keyPoint = json['keyPoint'] is String
        ? int.tryParse(json['keyPoint'])
        : json['keyPoint'].toInt();
  }
  if (json['batch'] != null) {
    data.batch = json['batch'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['locationName'] != null) {
    data.locationName = json['locationName'].toString();
  }
  if (json['locationAddr'] != null) {
    data.locationAddr = json['locationAddr'].toString();
  }
  if (json['role'] != null) {
    data.role = json['role'];
  }
  if (json['loginTime'] != null) {
    data.loginTime = json['loginTime'] is String
        ? int.tryParse(json['loginTime'])
        : json['loginTime'].toInt();
  }
  if (json['liveness'] != null) {
    data.liveness = json['liveness'] is String
        ? int.tryParse(json['liveness'])
        : json['liveness'].toInt();
  }
  if (json['views'] != null) {
    data.views = json['views'] is String
        ? int.tryParse(json['views'])
        : json['views'].toInt();
  }
  return data;
}

Map<String, dynamic> customerDetailsInfoEntityToJson(
    CustomerDetailsInfoEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['userId'] = entity.userId;
  data['merchantCode'] = entity.merchantCode;
  data['customerId'] = entity.customerId;
  data['customer'] = entity.customer;
  data['customerHeadimg'] = entity.customerHeadimg;
  data['phone'] = entity.phone;
  data['time'] = entity.time;
  data['keyPoint'] = entity.keyPoint;
  data['batch'] = entity.batch;
  data['type'] = entity.type;
  data['locationName'] = entity.locationName;
  data['locationAddr'] = entity.locationAddr;
  data['role'] = entity.role;
  data['loginTime'] = entity.loginTime;
  data['liveness'] = entity.liveness;
  data['views'] = entity.views;
  return data;
}
