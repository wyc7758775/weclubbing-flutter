import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///功能列表
class ResidentFunctionFilterEntity
    with JsonConvert<ResidentFunctionFilterEntity> {
  String? orderKey;
  bool? nextDisable;
  dynamic orderSort;
  int? count;
  int? index;
  @JSONField(name: "list")
  List<ResidentFunctionFilterList>? xList;
  dynamic extend;
  dynamic filter;
  dynamic filterKey;
  String? condition;
  bool? jumpEnable;
  bool? prevDisable;
  int? limit;
  bool? jumpDisable;
  int? page;
  String? searchValue;
  bool? firstDisable;
  bool? lastDisable;
}

class ResidentFunctionFilterList with JsonConvert<ResidentFunctionFilterList> {
  int? modifiedTime;
  String? code;
  String? icon;
  String? isNew;
  String? title;
  String? isType;
  String? isShow;
  List<ResidentFunctionFilterListCateArray>? cateArray;
  int? countCate;
  int? createdTime;
  List<ResidentFunctionFilterListCateList>? cateList;
  String? id;
  String? remarks;
  String? status;
}

class ResidentFunctionFilterListCateArray
    with JsonConvert<ResidentFunctionFilterListCateArray> {
  int? modifiedTime;
  String? channelPro;
  String? code;
  String? branchStore;
  String? ultimate;
  String? channel;
  String? mainStore;
  String? store365;
  String? merchant;
  String? store1365;
  String? isNew;
  String? store365Small;
  String? title;
  String? isType;
  String? content;
  String? pCode;
  int? createdTime;
  String? id;
  String? cateIcon;
  String? remarks;
  String? status;
}

class ResidentFunctionFilterListCateList
    with JsonConvert<ResidentFunctionFilterListCateList> {
  int? modifiedTime;
  String? channelPro;
  String? code;
  String? branchStore;
  String? ultimate;
  String? channel;
  String? mainStore;
  String? store365;
  String? merchant;
  String? store1365;
  String? isNew;
  String? store365Small;
  String? title;
  String? isType;
  String? content;
  String? pCode;
  int? createdTime;
  String? id;
  String? status;
  String? cateIcon;
  String? remarks;
}
