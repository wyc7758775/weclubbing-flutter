import 'package:com_weclubbing_vicpalm/routes/wb_storage/models/wb_get_clerk_list_response_entity.dart';
import 'dart:convert';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_storage/models/wb_get_merchant_clerk_list_response_entity.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

wbGetClerkListResponseDataFromJson(
    WbGetClerkListResponseData data, Map<String, dynamic> json) {
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['merchantStatus'] != null) {
    data.merchantStatus = json['merchantStatus'] is String
        ? int.tryParse(json['merchantStatus'])
        : json['merchantStatus'].toInt();
  }
  if (json['role'] != null) {
    data.role = json['role'] is String
        ? int.tryParse(json['role'])
        : json['role'].toInt();
  }
  if (json['memberCount'] != null) {
    data.memberCount = json['memberCount'] is String
        ? int.tryParse(json['memberCount'])
        : json['memberCount'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'] is String
        ? int.tryParse(json['clerkId'])
        : json['clerkId'].toInt();
  }
  if (json['merchantHidden'] != null) {
    data.merchantHidden = json['merchantHidden'] is String
        ? int.tryParse(json['merchantHidden'])
        : json['merchantHidden'].toInt();
  }
  if (json['position'] != null) {
    data.position = json['position'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['merchantHeadimg'] != null) {
    data.merchantHeadimg = json['merchantHeadimg'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'].toString();
  }
  if (json['groupIds'] != null) {
    data.groupIds = json['groupIds'].toString();
  }
  if (json['getMerchantClerkListVersion'] != null) {
    data.getMerchantClerkListVersion =
        json['getMerchantClerkListVersion'] is String
            ? int.tryParse(json['getMerchantClerkListVersion'])
            : json['getMerchantClerkListVersion'].toInt();
  }
  if (json['members'] != null) {
    data.members = (json['members'] as List)
        .map((v) => WbGetMerchantClerkListResponseData().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> wbGetClerkListResponseDataToJson(
    WbGetClerkListResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['merchantCode'] = entity.merchantCode;
  data['merchantStatus'] = entity.merchantStatus;
  data['role'] = entity.role;
  data['memberCount'] = entity.memberCount;
  data['name'] = entity.name;
  data['clerkId'] = entity.clerkId;
  data['merchantHidden'] = entity.merchantHidden;
  data['position'] = entity.position;
  data['merchantType'] = entity.merchantType;
  data['merchantHeadimg'] = entity.merchantHeadimg;
  data['status'] = entity.status;
  data['merchantName'] = entity.merchantName;
  data['groupIds'] = entity.groupIds;
  data['getMerchantClerkListVersion'] = entity.getMerchantClerkListVersion;
  data['members'] = entity.members?.map((v) => v.toJson())?.toList();
  return data;
}
