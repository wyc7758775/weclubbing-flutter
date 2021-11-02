import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class GetImMemberClerkInfoEntityEntity
    with JsonConvert<GetImMemberClerkInfoEntityEntity> {
  bool? result;
  String? resultCode;
  String? message;
  GetImMemberClerkInfoEntityData? data;
}

class GetImMemberClerkInfoEntityData
    with JsonConvert<GetImMemberClerkInfoEntityData> {
  ///
  dynamic? orderKey;

  ///
  dynamic? orderSort;

  ///
  String? condition;

  ///
  dynamic? filterKey;

  ///
  dynamic? filter;

  ///
  dynamic? extend;

  ///
  int? count;

  ///

  @JSONField(name: "list")
  List<GetImMemberClerkInfoEntityDataList>? xList;

  int? index;

  ///
  int? limit;

  ///
  int? page;

  ///
  bool? jumpEnable;

  ///
  bool? jumpDisable;

  ///
  bool? firstDisable;

  ///
  bool? prevDisable;

  ///
  bool? nextDisable;

  ///
  bool? lastDisable;

  ///
  dynamic? searchValue;

  ///
}

class GetImMemberClerkInfoEntityDataList
    with JsonConvert<GetImMemberClerkInfoEntityDataList> {
  ///
  int? id;

  ///
  String? merchantCode;

  ///
  String? userId;

  ///
  String? name;

  ///
  String? headimg;

  ///
  int? role;

  ///
}
