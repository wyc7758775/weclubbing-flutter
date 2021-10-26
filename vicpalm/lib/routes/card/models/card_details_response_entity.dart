import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class CardDetailsResponseEntity with JsonConvert<CardDetailsResponseEntity> {
  /// 名片详情
  CardInfoResponseData? cardDetails;

  /// 获取前10名浏览数据
  List<GetBrowseByClerkIdResponseData>? browseRecord;
}

/// 名片详情
class CardInfoResponseData with JsonConvert<CardInfoResponseData> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? merchantCode;
  String? userId;
  String? name;
  String? company;
  String? companyShort;
  String? phone;
  String? email;
  String? addr;
  String? sex;
  String? headimg;
  String? merchantName;
  String? merchantAddr;
  String? merchantBg;
  List<String>? merchantBgUrls;
  String? merchantHeadimg;
  int? merchantCertified;
  String? position;
  String? qq;
  String? wx;
  String? merchantShortName;
  int? hot;
  int? shares;
  String? tagCode;
  String? tagName;
  String? merchantStatus;
  int? role;
  dynamic? parentUserId;
  String? clerkId;
  dynamic? cityId;
  String? userCode;
  int? lookEachOther;
  String? merchantUserId;
  dynamic? parentName;
  dynamic? clerkRead;
  String? videoUrl;

  /// 语音介绍
  String? voiceUrl;
  String? albumUrl;
  List<String>? albumUrlList;

  /// 签名
  String? signature;
  String? styleId;
  String? styleType;
  String? pendantUrl;
  String? bgskinUrl;
  String? clerkskinUrl;
  String? boxUrl;
  String? imgUrl;
  String? bgmUrl;
  String? videoDesc;
  String? live;
  String? liveId;
  String? isPrivate;
  dynamic? password;
  String? groupId;
  dynamic? merchantHidden;
  int? attention;
  int? memberCount;
  dynamic? optLimits;
  String? tagCodeBig;
  String? attachId;
  dynamic? departName;
  dynamic? departId;
  dynamic? workState;
  int? applyTime;
  dynamic? entryTime;
  int? branchCount;
  String? mainMerchantCode;
  String? clerkSourceType;
  String? voiceLength;
  String? blessing;
  dynamic? oldDeptkey;
  dynamic? oldDeptValue;
  dynamic? oldWorkStateKey;
  dynamic? oldWorkStateValue;
  String? merchantType;
  dynamic? merchantTypeAudit;
  List<GetOtherCardInfoResponseDataGroupList>? groupList;
  String? ultimate;
  String? channel;
}

class GetOtherCardInfoResponseDataGroupList
    with JsonConvert<GetOtherCardInfoResponseDataGroupList> {
  String? groupId;
  String? groupName;
}

/// 获取前10位浏览记录
class GetBrowseByClerkIdResponseData
    with JsonConvert<GetBrowseByClerkIdResponseData> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? userId;
  String? merchantCode;
  int? clerkId;
  dynamic? type;
  dynamic? clerk;
  bool? follow;
  String? headimg;
}
