import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///  积分、成长值列表返回
class GrowthAndIntegral with JsonConvert<GrowthAndIntegral> {
  String? id;
  String? createdTime;
  String? modifiedTime;
  String? code;
  String? vipStoreCode;
  String? userCode;
  String? status;
  dynamic? sex;
  dynamic? profession;
  dynamic? birthday;
  dynamic? address;
  String? statusName;
  dynamic? readyPhone;
  int? readyBalance;
  int? growthValue;
  int? integral;
  int? balance;
  String? balanceYuan;
  dynamic? vipLevelInfo;
  String? nickname;
  String? phone;
  String? headimg;
  String? userId;
  dynamic? tips;
  dynamic? historyPage;
  List<GrowthAndIntegralHistoryPageForClient>? historyPageForClient;
  int? historyPageForClientCount;
  int? historyPageForClientCurrentCount;
  List<GrowthAndIntegralHistorySourceTypes>? historySourceTypes;
  dynamic? physicalCardID;
  String? vipType;
  String? vipTypeName;
  String? userStatus;
  String? userStatusName;
  String? statusEnum;
}

class GrowthAndIntegralHistoryPageForClient
    with JsonConvert<GrowthAndIntegralHistoryPageForClient> {
  String? keyName;
  List<GrowthAndIntegralHistoryPageForClientValue>? value;
  int? sortValue1;
  int? sortValue2;
}

class GrowthAndIntegralHistoryPageForClientValue
    with JsonConvert<GrowthAndIntegralHistoryPageForClientValue> {
  String? id;
  String? createdTime;
  String? modifiedTime;
  String? code;
  String? vipUserCode;
  int? value;
  String? valueStr;
  String? operation;
  String? type;
  String? remarks;
  String? historySource;
  String? historySourceName;
  String? status;
  String? statusName;
  String? iconUrl;
  String? operationEnum;
  String? statusEnum;
  String? historySourceEnum;
  String? typeEnum;
}

class GrowthAndIntegralHistorySourceTypes
    with JsonConvert<GrowthAndIntegralHistorySourceTypes> {
  String? keyName;
  String? value;
  int? sortValue1;
  int? sortValue2;
}
