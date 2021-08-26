import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 查询验证状态
class PersonalCert with JsonConvert<PersonalCert> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? userId;
  String? type;
  String? name;
  String? urls;
  String? url;
  // dynamic memo;
  String? operatorId;
  int? operatorTime;
  int? audit;
  // dynamic validST;
  // dynamic validET;
  // dynamic batchCode;
  // dynamic bankCardData;
  // dynamic corpName;
  // dynamic corpIdCard;
  // dynamic corpIdCardPic;
  // dynamic corpValidST;
  // dynamic corpValidET;
  // dynamic authorizationDate;
}
