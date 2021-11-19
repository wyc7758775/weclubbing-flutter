import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 名片商城返回值
class InreWardResponse with JsonConvert<InreWardResponse> {
  dynamic? orderKey;
  dynamic? orderSort;
  String? condition;
  dynamic? filterKey;
  dynamic? filter;
  dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<InreWardResponseList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  bool? jumpEnable;
  dynamic? searchValue;
}

class InreWardResponseList with JsonConvert<InreWardResponseList> {
  int? id;
  String? code;
  String? title;
  String? tagCode;
  String? tagName;
  String? typeCode;
  String? addressType;
  String? fileJson;
  int? lng;
  int? lat;
  int? maxPrice;
  int? minPrice;
  int? total;
  int? totalNum;
  int? sort;
  InreWardResponseListProduct? product;
  InreWardResponseListMerchant? merchant;
  dynamic? onshelf;
  List<InreWardResponseListInRewardEventProduct>? inRewardEventProduct;
  dynamic? activityInfo;
  String? typeCodeName;
  String? minPriceYuan;
  String? maxPriceYuan;
}

class InreWardResponseListProduct
    with JsonConvert<InreWardResponseListProduct> {
  String? code;
  int? id;
  String? typeCode;
}

class InreWardResponseListMerchant
    with JsonConvert<InreWardResponseListMerchant> {
  String? code;
  double? lng;
  List<String>? bgUrls;
  String? name;
  int? id;
  int? userId;
  double? lat;
}

class InreWardResponseListInRewardEventProduct
    with JsonConvert<InreWardResponseListInRewardEventProduct> {
  String? skuProperties;
  int? bonus;
  int? managerBonus;
  int? discountPrice;
}
