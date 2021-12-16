import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class MemberCardListEntity with JsonConvert<MemberCardListEntity> {
  // dynamic orderKey;
  // dynamic orderSort;
  String? condition;
  // dynamic filter;
  // dynamic extend;
  int? count;
  @JSONField(name: "list")
  List<MemberCardListItem>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  String? searchValue;
}

class MemberCardListItem with JsonConvert<MemberCardListItem> {
  String? id;
  String? createdTime;
  String? modifiedTime;
  String? code;
  String? vipStoreCode;
  String? headImg;
  String? mainImg;
  String? coverImg;
  String? name;
  String? remarks;
  String? status;
  String? statusName;
  int? noDel;
  String? notes;
  int? growthValue;
  int? integral;
  int? balance;
  String? balanceYuan;
  // dynamic vipLevelInfo;
  // dynamic nextVipLevelInfo;
  String? nickname;
  String? phone;
  String? userHeadimg;
  String? userId;
  // dynamic tips;
  String? storeCode;
  int? couponCount;
  int? storeHidden;
  int? storeStatus;
  String? statusEnum;
}
