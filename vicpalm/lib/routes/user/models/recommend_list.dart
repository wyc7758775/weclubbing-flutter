///
import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 精选举荐返回实体
class RecommendList with JsonConvert<RecommendList> {
  ///
  //  dynamic orderKey;

  ///
  //  dynamic orderSort;

  ///
  String? condition;

  ///
  //  dynamic filterKey;

  ///
  String? filter;

  ///
  //  dynamic extend;

  ///
  int? count;
  @JSONField(name: "list")

  ///
  List<RecommendListList>? xList;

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
  bool? firstDisable;

  ///
  bool? prevDisable;

  ///
  bool? jumpDisable;

  ///
  bool? jumpEnable;

  ///
  String? searchValue;
}

class RecommendListList with JsonConvert<RecommendListList> {
  ///
  String? id;

  ///
  int? createdTime;

  ///
  int? modifiedTime;

  ///
  int? pid;

  ///
  String? title;

  ///
  String? htmlData;

  ///
  //  dynamic htmlUrl;

  ///
  String? content;

  ///
  String? context;

  ///
  String? url;

  ///
  String? icon;

  ///
  String? sourceImage;

  ///
  String? media;

  ///
  int? reading;

  ///
  int? sharing;

  ///
  String? tag;

  ///
  int? isWeb;

  ///
  int? webVisible;

  ///
  //  dynamic webType;

  ///
  //  dynamic webTime;

  ///
  int? status;

  ///
  int? isFavorites;

  ///
  int? sort;

  ///
  //  dynamic jumpUrl;

  ///
  String? toMerchantIndex;

  ///
  bool? editor;
}
