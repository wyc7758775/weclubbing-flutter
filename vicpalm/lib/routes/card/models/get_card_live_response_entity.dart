import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GetCardLiveResponseEntity with JsonConvert<GetCardLiveResponseEntity> {
  late bool result;
  late String resultCode;
  late String message;
  late List<GetCardLiveResponseData> data;
}

class GetCardLiveResponseData with JsonConvert<GetCardLiveResponseData> {
  late dynamic clerkUserId;
  late String merchantCode;
  late String live;
  late String liveId;
  late String merchantHeadimg;
  late String merchantUserId;
  late dynamic clerkId;
  late dynamic clerkHeadimg;
  late String isPrivate;
  late String password;
  late String merchantName;
  late dynamic role;
  late List<String> merchantHeadimgUrl;
  late int merchantCertified;
  late String merchantTypeStatus;
  late String merchantType;
  late dynamic merchantTypeAudit;
  late String ultimate;
  late String channel;
}
