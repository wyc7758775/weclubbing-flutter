import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 查询验证状态
class PersonalCert with JsonConvert<PersonalCert> {
  ///
  String? id;

  ///
  int? createdTime;

  ///
  int? modifiedTime;

  ///
  int? status;

  ///
  String? userId;

  ///
  String? type;

  /// 名字
  String? name;

  /// 身份证图片地址 json的
  String? urls;

  /// 身份证号
  String? url;

  ///
  String? memo;

  ///
  String? operatorId;

  ///
  int? operatorTime;

  ///
  int? audit;

  /// 开始时间
  int? validST;

  /// 结束时间
  int? validET;
// dynamic? batchCode;
// dynamic? bankCardData;
// dynamic? corpName;
// dynamic? corpIdCard;
// dynamic? corpIdCardPic;
// dynamic? corpValidST;
// dynamic? corpValidET;
// dynamic? authorizationDate;
}
