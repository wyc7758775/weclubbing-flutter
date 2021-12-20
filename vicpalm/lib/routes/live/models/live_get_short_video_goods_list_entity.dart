import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class LiveGetShortVideoGoodsListEntity
    with JsonConvert<LiveGetShortVideoGoodsListEntity> {
  // dynamic? orderKey;
  // dynamic? orderSort;
  String? condition;

  // dynamic? filterKey;
  // dynamic? filter;
  // dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<LiveGetShortVideoGoodsListItem>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  bool? jumpEnable;
// dynamic? searchValue;
}

class LiveGetShortVideoGoodsListItem
    with JsonConvert<LiveGetShortVideoGoodsListItem> {
  int? id;
  String? code;
  String? onshelfCode;
  String? title;
  String? tagCode;
  String? tagName;
  String? typeCode;
  String? addressType;
  String? fileJson;
  double? lng;
  double? lat;
  int? total;
  int? totalNum;
  int? status;
  int? draft;
  int? priceChanged;
  int? maxPrice;
  int? minPrice;
  int? maxProfit;
  int? minProfit;
  int? stock;
  int? startTime;
  int? endTime;
  LiveGetShortVideoGoodsListItemProduct? product;
  LiveGetShortVideoGoodsListItemMerchant? merchant;

  // dynamic? onshelf;
  // dynamic? currentAuditEventSub;
  int? createdUserId;
  String? createdUserName;
  int? sort;

  // dynamic? isRead;
  String? merchantType;

  // dynamic? merchantTypeAudit;
  int? merchantTypeStatus;

  // dynamic? travelEventType;
  // dynamic? travelEventTypeName;
  int? houseEventCount;

  // dynamic? newsId;
  int? minRetailPrice;
  int? maxRetailPrice;
  int? minRetailProfit;

  // dynamic? activityInfo;
  String? statusName;
  String? typeCodeName;
  int? channelStatus;
  String? minPriceYuan;
  String? maxPriceYuan;
}

class LiveGetShortVideoGoodsListItemProduct
    with JsonConvert<LiveGetShortVideoGoodsListItemProduct> {
  int? returnAble;
  String? code;
  String? sourceType;
  int? id;
  String? typeCode;
  int? status;
}

class LiveGetShortVideoGoodsListItemMerchant
    with JsonConvert<LiveGetShortVideoGoodsListItemMerchant> {
  int? isRecommend;
  String? code;
  double? lng;
  List<String>? bgUrls;
  String? name;
  int? id;
  int? userId;
  double? lat;
}
