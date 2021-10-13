import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class GetRecommendProductListResponseData
    with JsonConvert<GetRecommendProductListResponseData> {
  // dynamic? orderKey;
  // dynamic? orderSort;
  String? condition;
  // dynamic? filterKey;
  // dynamic? filter;
  // dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<GetRecommendProductListItem>? xList;
  int? index;
  int? limit;
  int? page;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  bool? firstDisable;
  bool? jumpEnable;
  bool? jumpDisable;
  // dynamic? searchValue;
}

class GetRecommendProductListItem
    with JsonConvert<GetRecommendProductListItem> {
  int? id;
  String? code;
  String? title;
  String? description;
  String? tagCode;
  String? tagName;
  String? typeCode;
  String? addressType;
  String? fileJson;
  double? lng;
  double? lat;
  int? maxPrice;
  int? minPrice;
  int? total;
  int? totalNum;
  int? status;
  // dynamic? storeCode;
  int? startTime;
  int? endTime;
  int? bonus;
  GetRecommendProductListItemProduct? product;
  GetRecommendProductListItemMerchant? merchant;
  // dynamic? onshelf;
  int? modifiedTime;
  // dynamic? introduce;
  int? weightVideo;
  int? weightMerchantType;
  int? weightTypeCode;
  int? weightManual;
  int? weightBrower;
  int? weightTime;
  int? weightSale;
  double? weightTimeC;
  int? weightSaleC;
  int? numPerUser;
  // dynamic? address;
  int? sort;
  // dynamic? travelEventType;
  // dynamic? travelEventTypeName;
  // dynamic? estateInfo;
  int? hot;
  // dynamic? distance;
  int? hasShareBonus;
  // dynamic? activityInfo;
  int? productStatus;
  int? isPopular;
  String? statusName;
  String? typeCodeName;
  double? weightTotal;
  String? maxPriceYuan;
  String? minPriceYuan;
}

class GetRecommendProductListItemProduct
    with JsonConvert<GetRecommendProductListItemProduct> {
  String? code;
  int? id;
  String? typeCode;
  int? status;
}

class GetRecommendProductListItemMerchant
    with JsonConvert<GetRecommendProductListItemMerchant> {
  String? code;
  double? lng;
  List<String>? bgUrls;
  String? name;
  int? id;
  int? userId;
  double? lat;
}
