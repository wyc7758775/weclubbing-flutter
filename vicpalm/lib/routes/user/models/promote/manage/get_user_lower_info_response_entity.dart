import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GetUserLowerInfoResponseData
    with JsonConvert<GetUserLowerInfoResponseData> {
  GetUserLowerInfoResponseDataIncome? income;
  GetUserLowerInfoResponseDataMerchant? merchant;
}

class GetUserLowerInfoResponseDataIncome
    with JsonConvert<GetUserLowerInfoResponseDataIncome> {
  int? sumUser;
  int? sumUserYear;
  int? sumUserQuarter;
  int? sumUserMonth;
  int? sumLower;
  int? sumLowerYear;
  int? sumLowerQuarter;
  int? sumLowerMonth;
}

class GetUserLowerInfoResponseDataMerchant
    with JsonConvert<GetUserLowerInfoResponseDataMerchant> {
  int? countUser;
  int? countUserYear;
  int? countUserQuarter;
  int? countUserMonth;
  int? countLower;
  int? countLowerYear;
  int? countLowerQuarter;
  int? countLowerMonth;
}
