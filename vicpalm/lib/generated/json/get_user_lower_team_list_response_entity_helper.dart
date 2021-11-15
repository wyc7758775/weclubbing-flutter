import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_lower_team_list_response_entity.dart';

getUserLowerTeamListResponseDataFromJson(
    GetUserLowerTeamListResponseData data, Map<String, dynamic> json) {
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
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['sex'] != null) {
    data.sex = json['sex'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['email'] != null) {
    data.email = json['email'];
  }
  if (json['birthday'] != null) {
    data.birthday = json['birthday'] is String
        ? int.tryParse(json['birthday'])
        : json['birthday'].toInt();
  }
  if (json['username'] != null) {
    data.username = json['username'].toString();
  }
  if (json['credentials'] != null) {
    data.credentials = json['credentials'].toString();
  }
  if (json['creatorId'] != null) {
    data.creatorId = json['creatorId'];
  }
  if (json['sno'] != null) {
    data.sno = json['sno'].toString();
  }
  if (json['nickname'] != null) {
    data.nickname = json['nickname'].toString();
  }
  if (json['promoter'] != null) {
    data.promoter = json['promoter'] is String
        ? int.tryParse(json['promoter'])
        : json['promoter'].toInt();
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  if (json['promoters'] != null) {
    data.promoters = json['promoters'] is String
        ? int.tryParse(json['promoters'])
        : json['promoters'].toInt();
  }
  if (json['merchants'] != null) {
    data.merchants = json['merchants'] is String
        ? int.tryParse(json['merchants'])
        : json['merchants'].toInt();
  }
  if (json['statusPartner'] != null) {
    data.statusPartner = json['statusPartner'] is String
        ? int.tryParse(json['statusPartner'])
        : json['statusPartner'].toInt();
  }
  if (json['promoterTime'] != null) {
    data.promoterTime = json['promoterTime'] is String
        ? int.tryParse(json['promoterTime'])
        : json['promoterTime'].toInt();
  }
  if (json['fixed'] != null) {
    data.fixed = json['fixed'] is String
        ? int.tryParse(json['fixed'])
        : json['fixed'].toInt();
  }
  if (json['relationAbleFeeMin'] != null) {
    data.relationAbleFeeMin = json['relationAbleFeeMin'] is String
        ? int.tryParse(json['relationAbleFeeMin'])
        : json['relationAbleFeeMin'].toInt();
  }
  if (json['regionAgentStaus'] != null) {
    data.regionAgentStaus = json['regionAgentStaus'] is String
        ? int.tryParse(json['regionAgentStaus'])
        : json['regionAgentStaus'].toInt();
  }
  if (json['relationAbleFeeMinAgent'] != null) {
    data.relationAbleFeeMinAgent = json['relationAbleFeeMinAgent'] is String
        ? int.tryParse(json['relationAbleFeeMinAgent'])
        : json['relationAbleFeeMinAgent'].toInt();
  }
  if (json['relationAbleFeeMinRegion'] != null) {
    data.relationAbleFeeMinRegion = json['relationAbleFeeMinRegion'] is String
        ? int.tryParse(json['relationAbleFeeMinRegion'])
        : json['relationAbleFeeMinRegion'].toInt();
  }
  if (json['yearFeePromoter'] != null) {
    data.yearFeePromoter = json['yearFeePromoter'] is String
        ? int.tryParse(json['yearFeePromoter'])
        : json['yearFeePromoter'].toInt();
  }
  if (json['yearFeeAgent'] != null) {
    data.yearFeeAgent = json['yearFeeAgent'] is String
        ? int.tryParse(json['yearFeeAgent'])
        : json['yearFeeAgent'].toInt();
  }
  if (json['yearCountPromoterMin'] != null) {
    data.yearCountPromoterMin = json['yearCountPromoterMin'] is String
        ? int.tryParse(json['yearCountPromoterMin'])
        : json['yearCountPromoterMin'].toInt();
  }
  if (json['yearCountAgentMin'] != null) {
    data.yearCountAgentMin = json['yearCountAgentMin'] is String
        ? int.tryParse(json['yearCountAgentMin'])
        : json['yearCountAgentMin'].toInt();
  }
  if (json['feeSumPromoterMin'] != null) {
    data.feeSumPromoterMin = json['feeSumPromoterMin'] is String
        ? int.tryParse(json['feeSumPromoterMin'])
        : json['feeSumPromoterMin'].toInt();
  }
  if (json['feeSumAgentMin'] != null) {
    data.feeSumAgentMin = json['feeSumAgentMin'] is String
        ? int.tryParse(json['feeSumAgentMin'])
        : json['feeSumAgentMin'].toInt();
  }
  if (json['yearCountPromoter'] != null) {
    data.yearCountPromoter = json['yearCountPromoter'] is String
        ? int.tryParse(json['yearCountPromoter'])
        : json['yearCountPromoter'].toInt();
  }
  if (json['yearCountAgent'] != null) {
    data.yearCountAgent = json['yearCountAgent'] is String
        ? int.tryParse(json['yearCountAgent'])
        : json['yearCountAgent'].toInt();
  }
  if (json['feeSumPromoter'] != null) {
    data.feeSumPromoter = json['feeSumPromoter'] is String
        ? int.tryParse(json['feeSumPromoter'])
        : json['feeSumPromoter'].toInt();
  }
  if (json['feeSumAgent'] != null) {
    data.feeSumAgent = json['feeSumAgent'] is String
        ? int.tryParse(json['feeSumAgent'])
        : json['feeSumAgent'].toInt();
  }
  if (json['minCountStarPartner'] != null) {
    data.minCountStarPartner = json['minCountStarPartner'] is String
        ? int.tryParse(json['minCountStarPartner'])
        : json['minCountStarPartner'].toInt();
  }
  if (json['countStarPartner'] != null) {
    data.countStarPartner = json['countStarPartner'] is String
        ? int.tryParse(json['countStarPartner'])
        : json['countStarPartner'].toInt();
  }
  if (json['fixedStar'] != null) {
    data.fixedStar = json['fixedStar'] is String
        ? int.tryParse(json['fixedStar'])
        : json['fixedStar'].toInt();
  }
  if (json['fixedRelationAble'] != null) {
    data.fixedRelationAble = json['fixedRelationAble'] is String
        ? int.tryParse(json['fixedRelationAble'])
        : json['fixedRelationAble'].toInt();
  }
  if (json['relationAble'] != null) {
    data.relationAble = json['relationAble'];
  }
  if (json['partner'] != null) {
    data.partner = json['partner'] is String
        ? int.tryParse(json['partner'])
        : json['partner'].toInt();
  }
  if (json['star'] != null) {
    data.star = json['star'] is String
        ? int.tryParse(json['star'])
        : json['star'].toInt();
  }
  if (json['settleAble'] != null) {
    data.settleAble = json['settleAble'];
  }
  if (json['yearCountMin'] != null) {
    data.yearCountMin = json['yearCountMin'] is String
        ? int.tryParse(json['yearCountMin'])
        : json['yearCountMin'].toInt();
  }
  if (json['feeSumMin'] != null) {
    data.feeSumMin = json['feeSumMin'] is String
        ? int.tryParse(json['feeSumMin'])
        : json['feeSumMin'].toInt();
  }
  if (json['relationAbleFee'] != null) {
    data.relationAbleFee = json['relationAbleFee'] is String
        ? int.tryParse(json['relationAbleFee'])
        : json['relationAbleFee'].toInt();
  }
  if (json['yearCount'] != null) {
    data.yearCount = json['yearCount'] is String
        ? int.tryParse(json['yearCount'])
        : json['yearCount'].toInt();
  }
  if (json['feeSum'] != null) {
    data.feeSum = json['feeSum'] is String
        ? int.tryParse(json['feeSum'])
        : json['feeSum'].toInt();
  }
  if (json['principalId'] != null) {
    data.principalId = json['principalId'].toString();
  }
  if (json['mobile'] != null) {
    data.mobile = json['mobile'].toString();
  }
  if (json['nameWithNicknameWithPhone'] != null) {
    data.nameWithNicknameWithPhone =
        json['nameWithNicknameWithPhone'].toString();
  }
  if (json['nameWithNickname'] != null) {
    data.nameWithNickname = json['nameWithNickname'].toString();
  }
  if (json['nameWithPhone'] != null) {
    data.nameWithPhone = json['nameWithPhone'].toString();
  }
  if (json['principal'] != null) {
    data.principal = json['principal'].toString();
  }
  if (json['disable'] != null) {
    data.disable = json['disable'];
  }
  if (json['enable'] != null) {
    data.enable = json['enable'];
  }
  if (json['locked'] != null) {
    data.locked = json['locked'];
  }
  return data;
}

Map<String, dynamic> getUserLowerTeamListResponseDataToJson(
    GetUserLowerTeamListResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['name'] = entity.name;
  data['sex'] = entity.sex;
  data['phone'] = entity.phone;
  data['headimg'] = entity.headimg;
  data['email'] = entity.email;
  data['birthday'] = entity.birthday;
  data['username'] = entity.username;
  data['credentials'] = entity.credentials;
  data['creatorId'] = entity.creatorId;
  data['sno'] = entity.sno;
  data['nickname'] = entity.nickname;
  data['promoter'] = entity.promoter;
  data['promoterCode'] = entity.promoterCode;
  data['promoters'] = entity.promoters;
  data['merchants'] = entity.merchants;
  data['statusPartner'] = entity.statusPartner;
  data['promoterTime'] = entity.promoterTime;
  data['fixed'] = entity.fixed;
  data['relationAbleFeeMin'] = entity.relationAbleFeeMin;
  data['regionAgentStaus'] = entity.regionAgentStaus;
  data['relationAbleFeeMinAgent'] = entity.relationAbleFeeMinAgent;
  data['relationAbleFeeMinRegion'] = entity.relationAbleFeeMinRegion;
  data['yearFeePromoter'] = entity.yearFeePromoter;
  data['yearFeeAgent'] = entity.yearFeeAgent;
  data['yearCountPromoterMin'] = entity.yearCountPromoterMin;
  data['yearCountAgentMin'] = entity.yearCountAgentMin;
  data['feeSumPromoterMin'] = entity.feeSumPromoterMin;
  data['feeSumAgentMin'] = entity.feeSumAgentMin;
  data['yearCountPromoter'] = entity.yearCountPromoter;
  data['yearCountAgent'] = entity.yearCountAgent;
  data['feeSumPromoter'] = entity.feeSumPromoter;
  data['feeSumAgent'] = entity.feeSumAgent;
  data['minCountStarPartner'] = entity.minCountStarPartner;
  data['countStarPartner'] = entity.countStarPartner;
  data['fixedStar'] = entity.fixedStar;
  data['fixedRelationAble'] = entity.fixedRelationAble;
  data['relationAble'] = entity.relationAble;
  data['partner'] = entity.partner;
  data['star'] = entity.star;
  data['settleAble'] = entity.settleAble;
  data['yearCountMin'] = entity.yearCountMin;
  data['feeSumMin'] = entity.feeSumMin;
  data['relationAbleFee'] = entity.relationAbleFee;
  data['yearCount'] = entity.yearCount;
  data['feeSum'] = entity.feeSum;
  data['principalId'] = entity.principalId;
  data['mobile'] = entity.mobile;
  data['nameWithNicknameWithPhone'] = entity.nameWithNicknameWithPhone;
  data['nameWithNickname'] = entity.nameWithNickname;
  data['nameWithPhone'] = entity.nameWithPhone;
  data['principal'] = entity.principal;
  data['disable'] = entity.disable;
  data['enable'] = entity.enable;
  data['locked'] = entity.locked;
  return data;
}
