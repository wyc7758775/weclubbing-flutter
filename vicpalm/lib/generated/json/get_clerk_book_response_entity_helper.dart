import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_clerk_book_response_entity.dart';

getClerkBookResponseDataFromJson(
    GetClerkBookResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'];
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'];
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['role'] != null) {
    data.role = json['role'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['focus'] != null) {
    data.focus = json['focus'];
  }
  if (json['parentUserId'] != null) {
    data.parentUserId = json['parentUserId'];
  }
  if (json['status'] != null) {
    data.status = json['status'].toString();
  }
  if (json['styleType'] != null) {
    data.styleType = json['styleType'].toString();
  }
  if (json['lookEachOther'] != null) {
    data.lookEachOther = json['lookEachOther'] is String
        ? int.tryParse(json['lookEachOther'])
        : json['lookEachOther'].toInt();
  }
  if (json['toOthersMerchantCode'] != null) {
    data.toOthersMerchantCode = json['toOthersMerchantCode'].toString();
  }
  if (json['toOthersClerkId'] != null) {
    data.toOthersClerkId = json['toOthersClerkId'].toString();
  }
  if (json['position'] != null) {
    data.position = json['position'];
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'];
  }
  if (json['memberCount'] != null) {
    data.memberCount = json['memberCount'] is String
        ? int.tryParse(json['memberCount'])
        : json['memberCount'].toInt();
  }
  if (json['optLimits'] != null) {
    data.optLimits = json['optLimits'];
  }
  if (json['recordLabel'] != null) {
    data.recordLabel = json['recordLabel'];
  }
  return data;
}

Map<String, dynamic> getClerkBookResponseDataToJson(
    GetClerkBookResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['userId'] = entity.userId;
  data['clerkId'] = entity.clerkId;
  data['name'] = entity.name;
  data['headimg'] = entity.headimg;
  data['phone'] = entity.phone;
  data['merchantCode'] = entity.merchantCode;
  data['role'] = entity.role;
  data['tagName'] = entity.tagName;
  data['focus'] = entity.focus;
  data['parentUserId'] = entity.parentUserId;
  data['status'] = entity.status;
  data['styleType'] = entity.styleType;
  data['lookEachOther'] = entity.lookEachOther;
  data['toOthersMerchantCode'] = entity.toOthersMerchantCode;
  data['toOthersClerkId'] = entity.toOthersClerkId;
  data['position'] = entity.position;
  data['merchantName'] = entity.merchantName;
  data['memberCount'] = entity.memberCount;
  data['optLimits'] = entity.optLimits;
  data['recordLabel'] = entity.recordLabel;
  return data;
}
