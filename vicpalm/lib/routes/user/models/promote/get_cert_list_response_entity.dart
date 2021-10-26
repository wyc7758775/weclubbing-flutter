import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GetCertListResponseData with JsonConvert<GetCertListResponseData> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? status;
  String? userId;
  String? type;
  String? name;
  String? urls;
  String? url;
  dynamic? memo;
  String? operatorId;
  int? operatorTime;
  int? audit;
  int? validST;
  dynamic? validET;
  dynamic? batchCode;
  GetCertListResponseDataBankCardData? bankCardData;
  String? corpName;
  String? corpIdCard;
  String? corpIdCardPic;
  int? corpValidST;
  int? corpValidET;
  int? authorizationDate;
}

class GetCertListResponseDataBankCardData
    with JsonConvert<GetCertListResponseDataBankCardData> {
  String? bankCard;
  String? phone;
  String? idCard;
  String? name;
}
