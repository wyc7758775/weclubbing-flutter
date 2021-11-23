import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class LivePushPreparesEntity with JsonConvert<LivePushPreparesEntity> {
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
  List<LivePushPreparesList>? xList;

  ///
  int? index;

  ///
  int? limit;

  ///
  int? page;

  ///
  bool? jumpEnable;

  ///
  bool? prevDisable;

  ///
  bool? nextDisable;

  ///
  bool? lastDisable;

  ///
  bool? jumpDisable;

  ///
  bool? firstDisable;

  ///
  // dynamic? searchValue;

  ///
}

class LivePushPreparesList with JsonConvert<LivePushPreparesList> {
  ///
  int? id;

  ///
  String? chatroomId;

  ///
  String? title;

  ///
  String? bgUrl;

  ///
  int? beginTime;

  ///
  int? status;

  ///
}
