import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 结算清单返回值
class UnExamineInfo with JsonConvert<UnExamineInfo> {
  // late dynamic orderKey;
  // late dynamic orderSort;
  late String condition;
  // late dynamic filterKey;
  // late dynamic filter;
  // late dynamic extend;
  late int count;
  @JSONField(name: "list")
  late List<UnExamineInfoList> xList;
  late int index;
  late int limit;
  late int page;
  late bool jumpEnable;
  late bool jumpDisable;
  late bool firstDisable;
  late bool prevDisable;
  late bool nextDisable;
  late bool lastDisable;
  // late dynamic searchValue;
}

class UnExamineInfoList with JsonConvert<UnExamineInfoList> {
  late int id;
  late String code;
  late int status;
  late String userId;
  late int createdTime;
  late int tradingTime;
  late int settledTime;
  late int amount;
  late String memo;
  late String type;
  late String relationType;
  late String relationCode;
  late String batchNum;
  // late dynamic result;
  late int serviceAmount;
  late int isReaded;
  // late dynamic payMode;
  late String summary;
  late String picture;
  late String title;
  late String statusName;
  late String amountYuan;
  late String batchName;
}
