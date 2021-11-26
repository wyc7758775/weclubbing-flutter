import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class LivePushProductsEntity with JsonConvert<LivePushProductsEntity> {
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
  List<LivePushProductsList>? xList;

  ///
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
  // dynamic? searchValue;

  ///
}

class LivePushProductsList with JsonConvert<LivePushProductsList> {
  ///
  int? id;

  ///
  String? code;

  ///
  String? title;

  ///
  String? tagCode;

  ///
  String? tagName;

  ///
  String? typeCode;

  ///
  String? addressType;

  ///
  String? fileJson;

  ///
  double? lng;

  ///
  double? lat;

  ///
  int? maxPrice;

  ///
  int? minPrice;

  ///
  int? total;

  ///
  int? totalNum;

  ///
  int? sort;

  ///
  LivePushProductsListProduct? product;

  ///
  LivePushProductsListMerchant? merchant;

  ///
  // dynamic? onshelf;

  ///
  List<LivePushProductsListInRewardEventProduct>? inRewardEventProduct;

  ///
  // dynamic? activityInfo;

  ///
  String? typeCodeName;

  ///
  String? maxPriceYuan;

  ///
  String? minPriceYuan;

  ///
}

class LivePushProductsListProduct
    with JsonConvert<LivePushProductsListProduct> {
  ///
  String? code;

  ///
  int? id;

  ///
  String? typeCode;

  ///
}

class LivePushProductsListMerchant
    with JsonConvert<LivePushProductsListMerchant> {
  ///
  String? code;

  ///
  double? lng;

  ///
  List<String>? bgUrls;

  ///
  String? name;

  ///
  int? id;

  ///
  int? userId;

  ///
  double? lat;

  ///
}

class LivePushProductsListInRewardEventProduct
    with JsonConvert<LivePushProductsListInRewardEventProduct> {
  ///
  String? skuProperties;

  ///
  int? bonus;

  ///
  int? managerBonus;

  ///
  int? discountPrice;

  ///
}
