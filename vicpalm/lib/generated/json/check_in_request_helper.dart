import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/check_in_request.dart';

checkInRequestFromJson(CheckInRequest data, Map<String, dynamic> json) {
  if (json['stepType'] != null) {
    data.stepType = json['stepType'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['checkInType'] != null) {
    data.checkInType = json['checkInType'].toString();
  }
  if (json['frpCode'] != null) {
    data.frpCode = json['frpCode'].toString();
  }
  if (json['openId'] != null) {
    data.openId = json['openId'].toString();
  }
  if (json['appId'] != null) {
    data.appId = json['appId'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['shortName'] != null) {
    data.shortName = json['shortName'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['albumBg'] != null) {
    data.albumBg = json['albumBg'].toString();
  }
  if (json['clerkHeadimg'] != null) {
    data.clerkHeadimg = json['clerkHeadimg'].toString();
  }
  if (json['clerkPhone'] != null) {
    data.clerkPhone = json['clerkPhone'].toString();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagList'] != null) {
    data.tagList = json['tagList'].toString();
  }
  if (json['bgUrls'] != null) {
    data.bgUrls = json['bgUrls'].toString();
  }
  if (json['openingTime'] != null) {
    data.openingTime = json['openingTime'].toString();
  }
  if (json['intro'] != null) {
    data.intro = json['intro'].toString();
  }
  if (json['ticketCode'] != null) {
    data.ticketCode = json['ticketCode'].toString();
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  if (json['incharge'] != null) {
    data.incharge = json['incharge'].toString();
  }
  if (json['inchargePhone'] != null) {
    data.inchargePhone = json['inchargePhone'].toString();
  }
  if (json['docs'] != null) {
    data.docs = json['docs'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['clerkFormId'] != null) {
    data.clerkFormId = json['clerkFormId'].toString();
  }
  if (json['clerkWx'] != null) {
    data.clerkWx = json['clerkWx'].toString();
  }
  if (json['clerkName'] != null) {
    data.clerkName = json['clerkName'].toString();
  }
  if (json['clerkPosition'] != null) {
    data.clerkPosition = json['clerkPosition'].toString();
  }
  if (json['bankCard'] != null) {
    data.bankCard = json['bankCard'].toString();
  }
  if (json['services'] != null) {
    data.services = json['services'].toString();
  }
  if (json['nature'] != null) {
    data.nature = json['nature'] is String
        ? int.tryParse(json['nature'])
        : json['nature'].toInt();
  }
  return data;
}

Map<String, dynamic> checkInRequestToJson(CheckInRequest entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['stepType'] = entity.stepType;
  data['merchantType'] = entity.merchantType;
  data['checkInType'] = entity.checkInType;
  data['frpCode'] = entity.frpCode;
  data['openId'] = entity.openId;
  data['appId'] = entity.appId;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['name'] = entity.name;
  data['shortName'] = entity.shortName;
  data['phone'] = entity.phone;
  data['addr'] = entity.addr;
  data['headimg'] = entity.headimg;
  data['albumBg'] = entity.albumBg;
  data['clerkHeadimg'] = entity.clerkHeadimg;
  data['clerkPhone'] = entity.clerkPhone;
  data['tagCode'] = entity.tagCode;
  data['tagList'] = entity.tagList;
  data['bgUrls'] = entity.bgUrls;
  data['openingTime'] = entity.openingTime;
  data['intro'] = entity.intro;
  data['ticketCode'] = entity.ticketCode;
  data['promoterCode'] = entity.promoterCode;
  data['incharge'] = entity.incharge;
  data['inchargePhone'] = entity.inchargePhone;
  data['docs'] = entity.docs;
  data['channel'] = entity.channel;
  data['clerkFormId'] = entity.clerkFormId;
  data['clerkWx'] = entity.clerkWx;
  data['clerkName'] = entity.clerkName;
  data['clerkPosition'] = entity.clerkPosition;
  data['bankCard'] = entity.bankCard;
  data['services'] = entity.services;
  data['nature'] = entity.nature;
  return data;
}
