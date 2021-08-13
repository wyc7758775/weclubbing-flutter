import 'package:com_weclubbing_vicpalm/routes/wb_storage/models/wb_get_merchant_clerk_list_response_entity.dart';
import 'dart:convert';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

wbGetMerchantClerkListResponseDataFromJson(
    WbGetMerchantClerkListResponseData data, Map<String, dynamic> json) {
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['role'] != null) {
    data.role = json['role'] is String
        ? int.tryParse(json['role'])
        : json['role'].toInt();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'] is String
        ? int.tryParse(json['clerkId'])
        : json['clerkId'].toInt();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'] is String
        ? int.tryParse(json['userId'])
        : json['userId'].toInt();
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['parentUserId'] != null) {
    data.parentUserId = json['parentUserId'] is String
        ? int.tryParse(json['parentUserId'])
        : json['parentUserId'].toInt();
  }
  return data;
}

Map<String, dynamic> wbGetMerchantClerkListResponseDataToJson(
    WbGetMerchantClerkListResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['merchantCode'] = entity.merchantCode;
  data['role'] = entity.role;
  data['headimg'] = entity.headimg;
  data['name'] = entity.name;
  data['clerkId'] = entity.clerkId;
  data['userId'] = entity.userId;
  data['userCode'] = entity.userCode;
  data['status'] = entity.status;
  data['parentUserId'] = entity.parentUserId;
  return data;
}
