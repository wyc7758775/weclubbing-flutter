import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GetUserCityListResponseData
    with JsonConvert<GetUserCityListResponseData> {
  String? id;
  String? code;
  dynamic? pcode;
  String? name;
  String? cityCode;
  int? agentUserId;
  dynamic? agentUserName;
  int? sort;
  double? lng;
  double? lat;
  int? tid;
  String? orderCode;
  String? pcodeStr;
}
