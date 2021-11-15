import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class BusinessTeamProductListEntity
    with JsonConvert<BusinessTeamProductListEntity> {
  // dynamic orderKey;
  // dynamic orderSort;
  String? condition;
  // dynamic filterKey;
  // dynamic filter;
  // dynamic extend;
  int? count;
  @JSONField(name: "list")
  List<BusinessTeamProductListList>? xList;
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

class BusinessTeamProductListList
    with JsonConvert<BusinessTeamProductListList> {
  int? orderAmount;
  String? code;
  int? num;
  int? beginTime;
  String? title;
  String? url;
}
