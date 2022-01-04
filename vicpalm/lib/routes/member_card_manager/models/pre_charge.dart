import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class PreCharge with JsonConvert<PreCharge> {
  dynamic? orderKey;
  dynamic? orderSort;
  String? condition;
  dynamic? filterKey;
  dynamic? filter;
  dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<PreChargeList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? lastDisable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? jumpEnable;
  dynamic? searchValue;
}

class PreChargeList with JsonConvert<PreChargeList> {
  int? recharge;
  int? expend;
  String? keyName;
  List<PreChargeListValue>? value;
}

class PreChargeListValue with JsonConvert<PreChargeListValue> {
  int? id;
  String? nickname;
  String? userCode;
  String? headImg;
  String? phone;
  String? merchantCode;
  String? merchantName;
  String? amount;
  String? type;
  int? time;
  String? remark;
  String? relationCode;
  dynamic? couponCode;
  dynamic? couponName;
  dynamic? cardCode;
}
