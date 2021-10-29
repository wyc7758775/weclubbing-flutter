import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GetUserTeamInfoResponseData
    with JsonConvert<GetUserTeamInfoResponseData> {
  GetUserTeamInfoResponseDataIncome? income;
  GetUserTeamInfoResponseDataMerchant? merchant;
}

class GetUserTeamInfoResponseDataIncome
    with JsonConvert<GetUserTeamInfoResponseDataIncome> {
  int? sum;
  int? sumLower;
  int? sumLowerUnder;
  int? sumYear;
  int? sumYearLower;
  int? sumYearLowerUnder;
  int? sumQuarter;
  int? sumQuarterLower;
  int? sumQuarterLowerUnder;
  int? sumMonth;
  int? sumMonthLower;
  int? sumMonthLowerUnder;
}

class GetUserTeamInfoResponseDataMerchant
    with JsonConvert<GetUserTeamInfoResponseDataMerchant> {
  int? count;
  int? countLower;
  int? countLowerUnder;
  int? countYear;
  int? countYearLower;
  int? countYearLowerUnder;
  int? countQuarter;
  int? countQuarterLower;
  int? countQuarterLowerUnder;
}
