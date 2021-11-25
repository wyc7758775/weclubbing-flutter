import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class LivePushAccountManageEntity
    with JsonConvert<LivePushAccountManageEntity> {
  ///
  // dynamic? orderKey;

  ///
  // dynamic? orderSort;

  ///
  String? condition;

  ///
  // dynamic? filterKey;

  ///
  // dynamic? filter;

  ///
  // dynamic? extend;

  ///
  int? count;

  ///
  @JSONField(name: "list")
  List<LivePushAccountManageList>? xList;

  ///
  int? index;

  ///
  int? limit;

  ///
  int? page;

  ///
  bool? nextDisable;

  ///
  bool? lastDisable;

  ///
  bool? jumpEnable;

  ///
  bool? jumpDisable;

  ///
  bool? firstDisable;

  ///
  bool? prevDisable;

  ///
  // dynamic? searchValue;

  ///
}

class LivePushAccountManageList with JsonConvert<LivePushAccountManageList> {
  ///
  int? id;

  ///
  String? code;

  ///
  int? status;

  ///
  String? userId;

  ///
  int? createdTime;

  ///
  int? tradingTime;

  ///
  int? settledTime;

  ///
  int? amount;

  ///
  String? memo;

  ///
  String? type;

  ///
  String? relationType;

  ///
  String? relationCode;

  ///
  String? batchNum;

  ///
  // dynamic? result;

  ///
  int? serviceAmount;

  ///
  int? isReaded;

  ///
  // dynamic? payMode;

  ///
  String? summary;

  ///
  String? picture;

  ///
  String? statusName;

  ///
  String? title;

  ///
  String? amountYuan;

  ///
  String? batchName;

  ///
}
