import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 身份认证和资质认证响应实体
class GetQualificationAndIdentityCertificationResponseEntity
    with JsonConvert<GetQualificationAndIdentityCertificationResponseEntity> {
  /// 身份认证
  GetPersonalCertResponseData? idCardCertification;

  /// 资质认证
  GetPersonalCertResponseData? licenseCertification;
}

class GetPersonalCertResponseData
    with JsonConvert<GetPersonalCertResponseData> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? userId;
  String? type;
  dynamic? name;
  String? urls;
  dynamic? url;
  String? memo;
  String? operatorId;
  int? operatorTime;
  int? audit;
  dynamic? validST;
  dynamic? validET;
  dynamic? batchCode;
  dynamic? bankCardData;
  dynamic? corpName;
  dynamic? corpIdCard;
  dynamic? corpIdCardPic;
  dynamic? corpValidST;
  dynamic? corpValidET;
  dynamic? authorizationDate;
}
