import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 结算清单返回值
class UnExamineInfo with JsonConvert<UnExamineInfo> {
  // dynamic orderKey;
  // dynamic orderSort;
  String? condition;
  // dynamic filterKey;
  // dynamic filter;
  // dynamic extend;
  int? count;
  @JSONField(name: "list")
  List<UnExamineInfoList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  // dynamic searchValue;
}

class UnExamineInfoList with JsonConvert<UnExamineInfoList> {
  int? id;
  String? code;
  int? status;
  String? userId;
  int? createdTime;
  int? tradingTime;
  int? settledTime;
  int? amount;
  String? memo;
  String? type;
  String? relationType;
  String? relationCode;
  String? batchNum;
  String? result;
  int? serviceAmount;
  int? isReaded;
  String? payMode;
  String? summary;
  String? picture;
  String? title;
  String? statusName;
  String? amountYuan;
  String? batchName;
  UnExamineInfoListRelation? relation;
}

class UnExamineInfoListRelation with JsonConvert<UnExamineInfoListRelation> {
  double? price;
  int? num;
  double? totalPrice;
}
