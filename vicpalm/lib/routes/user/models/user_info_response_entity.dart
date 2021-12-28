import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class UserInfoResponseData with JsonConvert<UserInfoResponseData> {
  int? merchantPermissions;
  int? modifiedTime;
  String? headimg;
  String? lvS;
  int? official;
  int? cityId;
  String? mainStoreCode;
  double? dis;
  String? password;
  bool? myOrder;
  bool? myAssist;
  String? intro;
  int? merchantTypeStatus;
  int? createdTime;
  int? promoter;
  List<UserInfoResponseDataCertList>? certList;
  String? id;
  String? vip;
  double? lat;
  UserInfoResponseDataMySolution? mySolution;
  String? merchantCode;
  String? creditD;
  double? lng;
  UserInfoResponseDataMySquare? mySquare;
  int? sort;
  String? phone;
  String? creditS;
  String? name;
  String? unionid;
  UserInfoResponseDataStepInfo? stepInfo;
  String? locationAddr;
  String? merchantTagCode;
  int? status;
  int? birthday;
  String? assetMark;
  bool? myBuy365;
  String? code;
  String? credentials;
  UserInfoResponseDataMyHelp? myHelp;
  UserInfoResponseDataMyMerchant? myMerchant;
  bool? myCommunity;
  String? cityName;
  String? nickname;
  String? merchantTagName;
  String? merchantType;
  bool? myPromoter;
  String? merchantTagCodeBig;
  String? salt;
  String? locationName;
  String? sex;
  bool? myBranchStore;
  String? sno;
  bool? myIncome;
  int? offlinePayment;
  String? lvD;
  List<UserInfoResponseDataMerchants>? merchants;
  String? username;
  int? ratio;
  String? promoterCode;
}

class UserInfoResponseDataCertList
    with JsonConvert<UserInfoResponseDataCertList> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? userId;
  String? type;
  String? name;

  // dynamic? urls;
  String? url;

  // dynamic? memo;
  // dynamic? operatorId;
  // dynamic? operatorTime;
  int? audit;
// dynamic? validST;
// dynamic? validET;
// dynamic? batchCode;
// dynamic? bankCardData;
// dynamic? corpName;
// dynamic? corpIdCard;
// dynamic? corpIdCardPic;
// dynamic? corpValidST;
// dynamic? corpValidET;
// dynamic? authorizationDate;
}

class UserInfoResponseDataMySolution
    with JsonConvert<UserInfoResponseDataMySolution> {
  bool? benchmarking;
  bool? learn;
}

class UserInfoResponseDataMySquare
    with JsonConvert<UserInfoResponseDataMySquare> {
  bool? product;
  bool? staffing;
  bool? recommend;
}

class UserInfoResponseDataMyHelp with JsonConvert<UserInfoResponseDataMyHelp> {
  bool? search;
  bool? service;
  bool? renew;
  bool? protocal;
}

class UserInfoResponseDataMyMerchant
    with JsonConvert<UserInfoResponseDataMyMerchant> {
  bool? news;
  bool? clerk;
  bool? template;
  bool? product;
  bool? agent;
  bool? file;
  bool? goods;
  bool? live;
  bool? info;
  bool? order;
  bool? upgradeAble;
}

class UserInfoResponseDataMerchants
    with JsonConvert<UserInfoResponseDataMerchants> {
  int? checkInET;
  int? canUpdate;
  String? code;
  String? role;
  String? headimg;
  int? clerkId;
  int? official;
  int? permission;
  String? tagName;
  int? userId;
  String? tagCodeBig;
  int? checkInST;
  String? name;
  String? merchantType;
  int? status;
}

class UserInfoResponseDataStepInfo
    with JsonConvert<UserInfoResponseDataStepInfo> {
  int? feeUnpay;
  String? fee;
  int? steps;
  int? feePay;
  String? stepIndex;
  String? createdTime;
  String? stepType;
  String? stepTypeName;
  String? step;
  int? status;
  String? text;
  List<UserInfoResponseDataStepInfoStepList>? stepList;
  @JSONField(name: "list")
  List<UserInfoResponseDataStepInfoXList>? xlist;
}

class UserInfoResponseDataStepInfoStepList
    with JsonConvert<UserInfoResponseDataStepInfoStepList> {
  String? modifiedTime;
  String? merchantCode;
  String? code;
  String? batchCode;
  String? fee;
  String? memo;
  int? steps;
  String? payType;
  String? createdTime;
  String? json;
  int? online;
  String? step;
  String? id;
  String? merchantType;
  int? status;

  ///settles:
}

class UserInfoResponseDataStepInfoXList
    with JsonConvert<UserInfoResponseDataStepInfoXList> {
  String? code;
  String? fee;
  String? timeField;
  String? name;
  String? timeType;
  String? timeTypeName;
  String? text;
  int? timeValue;
  String? ticketCode;
  int? feeRaw;
  String? promoterCode;
}
