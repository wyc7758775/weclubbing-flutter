import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';

userInfoResponseDataFromJson(
    UserInfoResponseData data, Map<String, dynamic> json) {
  if (json['merchantPermissions'] != null) {
    data.merchantPermissions = json['merchantPermissions'] is String
        ? int.tryParse(json['merchantPermissions'])
        : json['merchantPermissions'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['lvS'] != null) {
    data.lvS = json['lvS'].toString();
  }
  if (json['official'] != null) {
    data.official = json['official'] is String
        ? int.tryParse(json['official'])
        : json['official'].toInt();
  }
  if (json['cityId'] != null) {
    data.cityId = json['cityId'] is String
        ? int.tryParse(json['cityId'])
        : json['cityId'].toInt();
  }
  if (json['mainStoreCode'] != null) {
    data.mainStoreCode = json['mainStoreCode'].toString();
  }
  if (json['dis'] != null) {
    data.dis = json['dis'] is String
        ? double.tryParse(json['dis'])
        : json['dis'].toDouble();
  }
  if (json['password'] != null) {
    data.password = json['password'].toString();
  }
  if (json['myOrder'] != null) {
    data.myOrder = json['myOrder'];
  }
  if (json['myAssist'] != null) {
    data.myAssist = json['myAssist'];
  }
  if (json['intro'] != null) {
    data.intro = json['intro'].toString();
  }
  if (json['merchantTypeStatus'] != null) {
    data.merchantTypeStatus = json['merchantTypeStatus'] is String
        ? int.tryParse(json['merchantTypeStatus'])
        : json['merchantTypeStatus'].toInt();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['promoter'] != null) {
    data.promoter = json['promoter'] is String
        ? int.tryParse(json['promoter'])
        : json['promoter'].toInt();
  }
  if (json['certList'] != null) {
    data.certList = (json['certList'] as List)
        .map((v) => UserInfoResponseDataCertList().fromJson(v))
        .toList();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['vip'] != null) {
    data.vip = json['vip'].toString();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  if (json['mySolution'] != null) {
    data.mySolution =
        UserInfoResponseDataMySolution().fromJson(json['mySolution']);
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['creditD'] != null) {
    data.creditD = json['creditD'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['mySquare'] != null) {
    data.mySquare = UserInfoResponseDataMySquare().fromJson(json['mySquare']);
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['creditS'] != null) {
    data.creditS = json['creditS'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['unionid'] != null) {
    data.unionid = json['unionid'].toString();
  }
  if (json['stepInfo'] != null) {
    data.stepInfo = UserInfoResponseDataStepInfo().fromJson(json['stepInfo']);
  }
  if (json['locationAddr'] != null) {
    data.locationAddr = json['locationAddr'].toString();
  }
  if (json['merchantTagCode'] != null) {
    data.merchantTagCode = json['merchantTagCode'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['birthday'] != null) {
    data.birthday = json['birthday'] is String
        ? int.tryParse(json['birthday'])
        : json['birthday'].toInt();
  }
  if (json['assetMark'] != null) {
    data.assetMark = json['assetMark'].toString();
  }
  if (json['myBuy365'] != null) {
    data.myBuy365 = json['myBuy365'];
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['credentials'] != null) {
    data.credentials = json['credentials'].toString();
  }
  if (json['myHelp'] != null) {
    data.myHelp = UserInfoResponseDataMyHelp().fromJson(json['myHelp']);
  }
  if (json['myMerchant'] != null) {
    data.myMerchant =
        UserInfoResponseDataMyMerchant().fromJson(json['myMerchant']);
  }
  if (json['myCommunity'] != null) {
    data.myCommunity = json['myCommunity'];
  }
  if (json['cityName'] != null) {
    data.cityName = json['cityName'].toString();
  }
  if (json['nickname'] != null) {
    data.nickname = json['nickname'].toString();
  }
  if (json['merchantTagName'] != null) {
    data.merchantTagName = json['merchantTagName'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['myPromoter'] != null) {
    data.myPromoter = json['myPromoter'];
  }
  if (json['merchantTagCodeBig'] != null) {
    data.merchantTagCodeBig = json['merchantTagCodeBig'].toString();
  }
  if (json['salt'] != null) {
    data.salt = json['salt'].toString();
  }
  if (json['locationName'] != null) {
    data.locationName = json['locationName'].toString();
  }
  if (json['sex'] != null) {
    data.sex = json['sex'].toString();
  }
  if (json['myBranchStore'] != null) {
    data.myBranchStore = json['myBranchStore'];
  }
  if (json['sno'] != null) {
    data.sno = json['sno'].toString();
  }
  if (json['myIncome'] != null) {
    data.myIncome = json['myIncome'];
  }
  if (json['offlinePayment'] != null) {
    data.offlinePayment = json['offlinePayment'] is String
        ? int.tryParse(json['offlinePayment'])
        : json['offlinePayment'].toInt();
  }
  if (json['lvD'] != null) {
    data.lvD = json['lvD'].toString();
  }
  if (json['merchants'] != null) {
    data.merchants = (json['merchants'] as List)
        .map((v) => UserInfoResponseDataMerchants().fromJson(v))
        .toList();
  }
  if (json['username'] != null) {
    data.username = json['username'].toString();
  }
  if (json['ratio'] != null) {
    data.ratio = json['ratio'] is String
        ? int.tryParse(json['ratio'])
        : json['ratio'].toInt();
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  return data;
}

Map<String, dynamic> userInfoResponseDataToJson(UserInfoResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['merchantPermissions'] = entity.merchantPermissions;
  data['modifiedTime'] = entity.modifiedTime;
  data['headimg'] = entity.headimg;
  data['lvS'] = entity.lvS;
  data['official'] = entity.official;
  data['cityId'] = entity.cityId;
  data['mainStoreCode'] = entity.mainStoreCode;
  data['dis'] = entity.dis;
  data['password'] = entity.password;
  data['myOrder'] = entity.myOrder;
  data['myAssist'] = entity.myAssist;
  data['intro'] = entity.intro;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['createdTime'] = entity.createdTime;
  data['promoter'] = entity.promoter;
  data['certList'] = entity.certList?.map((v) => v.toJson())?.toList();
  data['id'] = entity.id;
  data['vip'] = entity.vip;
  data['lat'] = entity.lat;
  data['mySolution'] = entity.mySolution?.toJson();
  data['merchantCode'] = entity.merchantCode;
  data['creditD'] = entity.creditD;
  data['lng'] = entity.lng;
  data['mySquare'] = entity.mySquare?.toJson();
  data['sort'] = entity.sort;
  data['phone'] = entity.phone;
  data['creditS'] = entity.creditS;
  data['name'] = entity.name;
  data['unionid'] = entity.unionid;
  data['stepInfo'] = entity.stepInfo?.toJson();
  data['locationAddr'] = entity.locationAddr;
  data['merchantTagCode'] = entity.merchantTagCode;
  data['status'] = entity.status;
  data['birthday'] = entity.birthday;
  data['assetMark'] = entity.assetMark;
  data['myBuy365'] = entity.myBuy365;
  data['code'] = entity.code;
  data['credentials'] = entity.credentials;
  data['myHelp'] = entity.myHelp?.toJson();
  data['myMerchant'] = entity.myMerchant?.toJson();
  data['myCommunity'] = entity.myCommunity;
  data['cityName'] = entity.cityName;
  data['nickname'] = entity.nickname;
  data['merchantTagName'] = entity.merchantTagName;
  data['merchantType'] = entity.merchantType;
  data['myPromoter'] = entity.myPromoter;
  data['merchantTagCodeBig'] = entity.merchantTagCodeBig;
  data['salt'] = entity.salt;
  data['locationName'] = entity.locationName;
  data['sex'] = entity.sex;
  data['myBranchStore'] = entity.myBranchStore;
  data['sno'] = entity.sno;
  data['myIncome'] = entity.myIncome;
  data['offlinePayment'] = entity.offlinePayment;
  data['lvD'] = entity.lvD;
  data['merchants'] = entity.merchants?.map((v) => v.toJson())?.toList();
  data['username'] = entity.username;
  data['ratio'] = entity.ratio;
  data['promoterCode'] = entity.promoterCode;
  return data;
}

userInfoResponseDataCertListFromJson(
    UserInfoResponseDataCertList data, Map<String, dynamic> json) {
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
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['audit'] != null) {
    data.audit = json['audit'] is String
        ? int.tryParse(json['audit'])
        : json['audit'].toInt();
  }
  return data;
}

Map<String, dynamic> userInfoResponseDataCertListToJson(
    UserInfoResponseDataCertList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['userId'] = entity.userId;
  data['type'] = entity.type;
  data['name'] = entity.name;
  data['url'] = entity.url;
  data['audit'] = entity.audit;
  return data;
}

userInfoResponseDataMySolutionFromJson(
    UserInfoResponseDataMySolution data, Map<String, dynamic> json) {
  if (json['benchmarking'] != null) {
    data.benchmarking = json['benchmarking'];
  }
  if (json['learn'] != null) {
    data.learn = json['learn'];
  }
  return data;
}

Map<String, dynamic> userInfoResponseDataMySolutionToJson(
    UserInfoResponseDataMySolution entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['benchmarking'] = entity.benchmarking;
  data['learn'] = entity.learn;
  return data;
}

userInfoResponseDataMySquareFromJson(
    UserInfoResponseDataMySquare data, Map<String, dynamic> json) {
  if (json['product'] != null) {
    data.product = json['product'];
  }
  if (json['staffing'] != null) {
    data.staffing = json['staffing'];
  }
  if (json['recommend'] != null) {
    data.recommend = json['recommend'];
  }
  return data;
}

Map<String, dynamic> userInfoResponseDataMySquareToJson(
    UserInfoResponseDataMySquare entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['product'] = entity.product;
  data['staffing'] = entity.staffing;
  data['recommend'] = entity.recommend;
  return data;
}

userInfoResponseDataMyHelpFromJson(
    UserInfoResponseDataMyHelp data, Map<String, dynamic> json) {
  if (json['search'] != null) {
    data.search = json['search'];
  }
  if (json['service'] != null) {
    data.service = json['service'];
  }
  if (json['renew'] != null) {
    data.renew = json['renew'];
  }
  if (json['protocal'] != null) {
    data.protocal = json['protocal'];
  }
  return data;
}

Map<String, dynamic> userInfoResponseDataMyHelpToJson(
    UserInfoResponseDataMyHelp entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['search'] = entity.search;
  data['service'] = entity.service;
  data['renew'] = entity.renew;
  data['protocal'] = entity.protocal;
  return data;
}

userInfoResponseDataMyMerchantFromJson(
    UserInfoResponseDataMyMerchant data, Map<String, dynamic> json) {
  if (json['news'] != null) {
    data.news = json['news'];
  }
  if (json['clerk'] != null) {
    data.clerk = json['clerk'];
  }
  if (json['template'] != null) {
    data.template = json['template'];
  }
  if (json['product'] != null) {
    data.product = json['product'];
  }
  if (json['agent'] != null) {
    data.agent = json['agent'];
  }
  if (json['file'] != null) {
    data.file = json['file'];
  }
  if (json['goods'] != null) {
    data.goods = json['goods'];
  }
  if (json['live'] != null) {
    data.live = json['live'];
  }
  if (json['info'] != null) {
    data.info = json['info'];
  }
  if (json['order'] != null) {
    data.order = json['order'];
  }
  if (json['upgradeAble'] != null) {
    data.upgradeAble = json['upgradeAble'];
  }
  return data;
}

Map<String, dynamic> userInfoResponseDataMyMerchantToJson(
    UserInfoResponseDataMyMerchant entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['news'] = entity.news;
  data['clerk'] = entity.clerk;
  data['template'] = entity.template;
  data['product'] = entity.product;
  data['agent'] = entity.agent;
  data['file'] = entity.file;
  data['goods'] = entity.goods;
  data['live'] = entity.live;
  data['info'] = entity.info;
  data['order'] = entity.order;
  data['upgradeAble'] = entity.upgradeAble;
  return data;
}

userInfoResponseDataMerchantsFromJson(
    UserInfoResponseDataMerchants data, Map<String, dynamic> json) {
  if (json['checkInET'] != null) {
    data.checkInET = json['checkInET'] is String
        ? int.tryParse(json['checkInET'])
        : json['checkInET'].toInt();
  }
  if (json['canUpdate'] != null) {
    data.canUpdate = json['canUpdate'] is String
        ? int.tryParse(json['canUpdate'])
        : json['canUpdate'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['role'] != null) {
    data.role = json['role'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'] is String
        ? int.tryParse(json['clerkId'])
        : json['clerkId'].toInt();
  }
  if (json['official'] != null) {
    data.official = json['official'] is String
        ? int.tryParse(json['official'])
        : json['official'].toInt();
  }
  if (json['permission'] != null) {
    data.permission = json['permission'] is String
        ? int.tryParse(json['permission'])
        : json['permission'].toInt();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'] is String
        ? int.tryParse(json['userId'])
        : json['userId'].toInt();
  }
  if (json['tagCodeBig'] != null) {
    data.tagCodeBig = json['tagCodeBig'].toString();
  }
  if (json['checkInST'] != null) {
    data.checkInST = json['checkInST'] is String
        ? int.tryParse(json['checkInST'])
        : json['checkInST'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> userInfoResponseDataMerchantsToJson(
    UserInfoResponseDataMerchants entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['checkInET'] = entity.checkInET;
  data['canUpdate'] = entity.canUpdate;
  data['code'] = entity.code;
  data['role'] = entity.role;
  data['headimg'] = entity.headimg;
  data['clerkId'] = entity.clerkId;
  data['official'] = entity.official;
  data['permission'] = entity.permission;
  data['tagName'] = entity.tagName;
  data['userId'] = entity.userId;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['checkInST'] = entity.checkInST;
  data['name'] = entity.name;
  data['merchantType'] = entity.merchantType;
  data['status'] = entity.status;
  return data;
}

userInfoResponseDataStepInfoFromJson(
    UserInfoResponseDataStepInfo data, Map<String, dynamic> json) {
  if (json['feeUnpay'] != null) {
    data.feeUnpay = json['feeUnpay'] is String
        ? int.tryParse(json['feeUnpay'])
        : json['feeUnpay'].toInt();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
  }
  if (json['steps'] != null) {
    data.steps = json['steps'] is String
        ? int.tryParse(json['steps'])
        : json['steps'].toInt();
  }
  if (json['feePay'] != null) {
    data.feePay = json['feePay'] is String
        ? int.tryParse(json['feePay'])
        : json['feePay'].toInt();
  }
  if (json['stepIndex'] != null) {
    data.stepIndex = json['stepIndex'] is String
        ? int.tryParse(json['stepIndex'])
        : json['stepIndex'].toInt();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'].toString();
  }
  if (json['stepType'] != null) {
    data.stepType = json['stepType'].toString();
  }
  if (json['stepTypeName'] != null) {
    data.stepTypeName = json['stepTypeName'].toString();
  }
  if (json['step'] != null) {
    data.step = json['step'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['text'] != null) {
    data.text = json['text'].toString();
  }
  if (json['stepList'] != null) {
    data.stepList = (json['stepList'] as List)
        .map((v) => UserInfoResponseDataStepInfoStepList().fromJson(v))
        .toList();
  }
  if (json['list'] != null) {
    data.xlist = (json['list'] as List)
        .map((v) => UserInfoResponseDataStepInfoXList().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> userInfoResponseDataStepInfoToJson(
    UserInfoResponseDataStepInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['feeUnpay'] = entity.feeUnpay;
  data['fee'] = entity.fee;
  data['steps'] = entity.steps;
  data['feePay'] = entity.feePay;
  data['stepIndex'] = entity.stepIndex;
  data['createdTime'] = entity.createdTime;
  data['stepType'] = entity.stepType;
  data['stepTypeName'] = entity.stepTypeName;
  data['step'] = entity.step;
  data['status'] = entity.status;
  data['text'] = entity.text;
  data['stepList'] = entity.stepList?.map((v) => v.toJson())?.toList();
  data['list'] = entity.xlist?.map((v) => v.toJson())?.toList();
  return data;
}

userInfoResponseDataStepInfoStepListFromJson(
    UserInfoResponseDataStepInfoStepList data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['batchCode'] != null) {
    data.batchCode = json['batchCode'].toString();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
  }
  if (json['memo'] != null) {
    data.memo = json['memo'].toString();
  }
  if (json['steps'] != null) {
    data.steps = json['steps'] is String
        ? int.tryParse(json['steps'])
        : json['steps'].toInt();
  }
  if (json['payType'] != null) {
    data.payType = json['payType'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'].toString();
  }
  if (json['json'] != null) {
    data.json = json['json'].toString();
  }
  if (json['online'] != null) {
    data.online = json['online'] is String
        ? int.tryParse(json['online'])
        : json['online'].toInt();
  }
  if (json['step'] != null) {
    data.step = json['step'] is String
        ? int.tryParse(json['step'])
        : json['step'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> userInfoResponseDataStepInfoStepListToJson(
    UserInfoResponseDataStepInfoStepList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['merchantCode'] = entity.merchantCode;
  data['code'] = entity.code;
  data['batchCode'] = entity.batchCode;
  data['fee'] = entity.fee;
  data['memo'] = entity.memo;
  data['steps'] = entity.steps;
  data['payType'] = entity.payType;
  data['createdTime'] = entity.createdTime;
  data['json'] = entity.json;
  data['online'] = entity.online;
  data['step'] = entity.step;
  data['id'] = entity.id;
  data['merchantType'] = entity.merchantType;
  data['status'] = entity.status;
  return data;
}

userInfoResponseDataStepInfoXListFromJson(
    UserInfoResponseDataStepInfoXList data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
  }
  if (json['timeField'] != null) {
    data.timeField = json['timeField'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['timeType'] != null) {
    data.timeType = json['timeType'].toString();
  }
  if (json['timeTypeName'] != null) {
    data.timeTypeName = json['timeTypeName'].toString();
  }
  if (json['text'] != null) {
    data.text = json['text'].toString();
  }
  if (json['timeValue'] != null) {
    data.timeValue = json['timeValue'] is String
        ? int.tryParse(json['timeValue'])
        : json['timeValue'].toInt();
  }
  if (json['ticketCode'] != null) {
    data.ticketCode = json['ticketCode'].toString();
  }
  if (json['feeRaw'] != null) {
    data.feeRaw = json['feeRaw'] is String
        ? int.tryParse(json['feeRaw'])
        : json['feeRaw'].toInt();
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  return data;
}

Map<String, dynamic> userInfoResponseDataStepInfoXListToJson(
    UserInfoResponseDataStepInfoXList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['fee'] = entity.fee;
  data['timeField'] = entity.timeField;
  data['name'] = entity.name;
  data['timeType'] = entity.timeType;
  data['timeTypeName'] = entity.timeTypeName;
  data['text'] = entity.text;
  data['timeValue'] = entity.timeValue;
  data['ticketCode'] = entity.ticketCode;
  data['feeRaw'] = entity.feeRaw;
  data['promoterCode'] = entity.promoterCode;
  return data;
}
