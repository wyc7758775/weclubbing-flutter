import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';

memberCardDetailsEntityFromJson(
    MemberCardDetailsEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'].toString();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['vipStoreCode'] != null) {
    data.vipStoreCode = json['vipStoreCode'].toString();
  }
  if (json['headImg'] != null) {
    data.headImg = json['headImg'].toString();
  }
  if (json['mainImg'] != null) {
    data.mainImg = json['mainImg'].toString();
  }
  if (json['coverImg'] != null) {
    data.coverImg = json['coverImg'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['remarks'] != null) {
    data.remarks = json['remarks'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'].toString();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['noDel'] != null) {
    data.noDel = json['noDel'] is String
        ? int.tryParse(json['noDel'])
        : json['noDel'].toInt();
  }
  if (json['notes'] != null) {
    data.notes = json['notes'].toString();
  }
  if (json['growthValue'] != null) {
    data.growthValue = json['growthValue'] is String
        ? int.tryParse(json['growthValue'])
        : json['growthValue'].toInt();
  }
  if (json['integral'] != null) {
    data.integral = json['integral'] is String
        ? int.tryParse(json['integral'])
        : json['integral'].toInt();
  }
  if (json['balance'] != null) {
    data.balance = json['balance'] is String
        ? int.tryParse(json['balance'])
        : json['balance'].toInt();
  }
  if (json['balanceYuan'] != null) {
    data.balanceYuan = json['balanceYuan'].toString();
  }
  if (json['vipLevelInfo'] != null) {
    data.vipLevelInfo =
        MemberCardDetailsVipLevelInfo().fromJson(json['vipLevelInfo']);
  }
  if (json['nextVipLevelInfo'] != null) {
    data.nextVipLevelInfo =
        MemberCardDetailsNextVipLevelInfo().fromJson(json['nextVipLevelInfo']);
  }
  if (json['nickname'] != null) {
    data.nickname = json['nickname'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['userHeadimg'] != null) {
    data.userHeadimg = json['userHeadimg'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['tips'] != null) {
    data.tips = json['tips'].toString();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['couponCount'] != null) {
    data.couponCount = json['couponCount'] is String
        ? int.tryParse(json['couponCount'])
        : json['couponCount'].toInt();
  }
  if (json['storeHidden'] != null) {
    data.storeHidden = json['storeHidden'] is String
        ? int.tryParse(json['storeHidden'])
        : json['storeHidden'].toInt();
  }
  if (json['storeStatus'] != null) {
    data.storeStatus = json['storeStatus'] is String
        ? int.tryParse(json['storeStatus'])
        : json['storeStatus'].toInt();
  }
  if (json['statusEnum'] != null) {
    data.statusEnum = json['statusEnum'].toString();
  }
  return data;
}

Map<String, dynamic> memberCardDetailsEntityToJson(
    MemberCardDetailsEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['vipStoreCode'] = entity.vipStoreCode;
  data['headImg'] = entity.headImg;
  data['mainImg'] = entity.mainImg;
  data['coverImg'] = entity.coverImg;
  data['name'] = entity.name;
  data['remarks'] = entity.remarks;
  data['status'] = entity.status;
  data['statusName'] = entity.statusName;
  data['noDel'] = entity.noDel;
  data['notes'] = entity.notes;
  data['growthValue'] = entity.growthValue;
  data['integral'] = entity.integral;
  data['balance'] = entity.balance;
  data['balanceYuan'] = entity.balanceYuan;
  data['vipLevelInfo'] = entity.vipLevelInfo?.toJson();
  data['nextVipLevelInfo'] = entity.nextVipLevelInfo?.toJson();
  data['nickname'] = entity.nickname;
  data['phone'] = entity.phone;
  data['userHeadimg'] = entity.userHeadimg;
  data['userId'] = entity.userId;
  data['tips'] = entity.tips;
  data['storeCode'] = entity.storeCode;
  data['couponCount'] = entity.couponCount;
  data['storeHidden'] = entity.storeHidden;
  data['storeStatus'] = entity.storeStatus;
  data['statusEnum'] = entity.statusEnum;
  return data;
}

memberCardDetailsVipLevelInfoFromJson(
    MemberCardDetailsVipLevelInfo data, Map<String, dynamic> json) {
  if (json['initVal'] != null) {
    data.initVal = json['initVal'] is String
        ? int.tryParse(json['initVal'])
        : json['initVal'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['serialNum'] != null) {
    data.serialNum = json['serialNum'] is String
        ? int.tryParse(json['serialNum'])
        : json['serialNum'].toInt();
  }
  if (json['vipStoreCode'] != null) {
    data.vipStoreCode = json['vipStoreCode'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['finalVal'] != null) {
    data.finalVal = json['finalVal'] is String
        ? int.tryParse(json['finalVal'])
        : json['finalVal'].toInt();
  }
  return data;
}

Map<String, dynamic> memberCardDetailsVipLevelInfoToJson(
    MemberCardDetailsVipLevelInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['initVal'] = entity.initVal;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['serialNum'] = entity.serialNum;
  data['vipStoreCode'] = entity.vipStoreCode;
  data['name'] = entity.name;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['finalVal'] = entity.finalVal;
  return data;
}

memberCardDetailsNextVipLevelInfoFromJson(
    MemberCardDetailsNextVipLevelInfo data, Map<String, dynamic> json) {
  if (json['initVal'] != null) {
    data.initVal = json['initVal'] is String
        ? int.tryParse(json['initVal'])
        : json['initVal'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['serialNum'] != null) {
    data.serialNum = json['serialNum'] is String
        ? int.tryParse(json['serialNum'])
        : json['serialNum'].toInt();
  }
  if (json['vipStoreCode'] != null) {
    data.vipStoreCode = json['vipStoreCode'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['finalVal'] != null) {
    data.finalVal = json['finalVal'] is String
        ? int.tryParse(json['finalVal'])
        : json['finalVal'].toInt();
  }
  return data;
}

Map<String, dynamic> memberCardDetailsNextVipLevelInfoToJson(
    MemberCardDetailsNextVipLevelInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['initVal'] = entity.initVal;
  data['modifiedTime'] = entity.modifiedTime;
  data['code'] = entity.code;
  data['serialNum'] = entity.serialNum;
  data['vipStoreCode'] = entity.vipStoreCode;
  data['name'] = entity.name;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['finalVal'] = entity.finalVal;
  return data;
}
