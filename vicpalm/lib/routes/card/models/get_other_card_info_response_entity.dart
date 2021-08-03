import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GetOtherCardInfoResponseEntity
    with JsonConvert<GetOtherCardInfoResponseEntity> {
  late bool result;
  late String resultCode;
  late String message;
  late GetOtherCardInfoResponseData data;
}

class GetOtherCardInfoResponseData
    with JsonConvert<GetOtherCardInfoResponseData> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late int status;
  late String merchantCode;
  late String userId;
  late String name;
  late String company;
  late String companyShort;
  late String phone;
  late dynamic email;
  late String addr;
  late dynamic sex;
  late String headimg;
  late String merchantName;
  late String merchantAddr;
  late String merchantBg;
  late List<String> merchantBgUrls;
  late String merchantHeadimg;
  late int merchantCertified;
  late String position;
  late dynamic qq;
  late dynamic wx;
  late String merchantShortName;
  late int hot;
  late int shares;
  late String tagCode;
  late dynamic tagName;
  late String merchantStatus;
  late int role;
  late dynamic parentUserId;
  late String clerkId;
  late dynamic cityId;
  late String userCode;
  late int lookEachOther;
  late String merchantUserId;
  late dynamic parentName;
  late dynamic clerkRead;
  late dynamic videoUrl;
  late dynamic voiceUrl;
  late String albumUrl;
  late List<String> albumUrlList;
  late dynamic signature;
  late String styleId;
  late String styleType;
  late dynamic pendantUrl;
  late dynamic bgskinUrl;
  late dynamic clerkskinUrl;
  late dynamic boxUrl;
  late dynamic imgUrl;
  late dynamic bgmUrl;
  late dynamic videoDesc;
  late String live;
  late String liveId;
  late String isPrivate;
  late dynamic password;
  late String groupId;
  late dynamic merchantHidden;
  late int attention;
  late int memberCount;
  late dynamic optLimits;
  late String tagCodeBig;
  late String attachId;
  late dynamic departName;
  late dynamic departId;
  late dynamic workState;
  late int applyTime;
  late dynamic entryTime;
  late int branchCount;
  late String mainMerchantCode;
  late dynamic oldDeptkey;
  late dynamic oldDeptValue;
  late dynamic oldWorkStateKey;
  late dynamic oldWorkStateValue;
  late String merchantType;
  late dynamic merchantTypeAudit;
  late List<GetOtherCardInfoResponseDataGroupList> groupList;
  late String ultimate;
  late String channel;
}

class GetOtherCardInfoResponseDataGroupList
    with JsonConvert<GetOtherCardInfoResponseDataGroupList> {
  late String groupId;
  late String groupName;
}
