import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';

memberCardListEntityFromJson(
    MemberCardListEntity data, Map<String, dynamic> json) {
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => MemberCardListItem().fromJson(v))
        .toList();
  }
  if (json['index'] != null) {
    data.index = json['index'] is String
        ? int.tryParse(json['index'])
        : json['index'].toInt();
  }
  if (json['limit'] != null) {
    data.limit = json['limit'] is String
        ? int.tryParse(json['limit'])
        : json['limit'].toInt();
  }
  if (json['page'] != null) {
    data.page = json['page'] is String
        ? int.tryParse(json['page'])
        : json['page'].toInt();
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'].toString();
  }
  return data;
}

Map<String, dynamic> memberCardListEntityToJson(MemberCardListEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['condition'] = entity.condition;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpEnable'] = entity.jumpEnable;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['searchValue'] = entity.searchValue;
  return data;
}

memberCardListItemFromJson(MemberCardListItem data, Map<String, dynamic> json) {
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

Map<String, dynamic> memberCardListItemToJson(MemberCardListItem entity) {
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
  data['nickname'] = entity.nickname;
  data['phone'] = entity.phone;
  data['userHeadimg'] = entity.userHeadimg;
  data['userId'] = entity.userId;
  data['storeCode'] = entity.storeCode;
  data['couponCount'] = entity.couponCount;
  data['storeHidden'] = entity.storeHidden;
  data['storeStatus'] = entity.storeStatus;
  data['statusEnum'] = entity.statusEnum;
  return data;
}
