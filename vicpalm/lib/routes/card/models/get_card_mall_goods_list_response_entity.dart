import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class GetCardMallGoodsListResponseData
    with JsonConvert<GetCardMallGoodsListResponseData> {
  dynamic? orderKey;
  dynamic? orderSort;
  String? condition;
  dynamic? filterKey;
  dynamic? filter;
  dynamic? extend;
  int? count;
  @JSONField(name: "list")
  List<GetCardMallGoodsListResponseDataList>? xList;
  int? index;
  int? limit;
  int? page;
  bool? jumpEnable;
  bool? jumpDisable;
  bool? firstDisable;
  bool? prevDisable;
  bool? nextDisable;
  bool? lastDisable;
  dynamic? searchValue;
}

class GetCardMallGoodsListResponseDataList
    with JsonConvert<GetCardMallGoodsListResponseDataList> {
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
  GetCardMallGoodsListResponseDataListProduct? product;
  GetCardMallGoodsListResponseDataListMerchant? merchant;
  dynamic? onshelf;
  List<GetCardMallGoodsListResponseDataListInRewardEventProduct>?
      inRewardEventProduct;
  String? typeCodeName;
  String? maxPriceYuan;
  String? minPriceYuan;

  /// 为选择海报商品增加字段，是否选中
  bool? isChoose = false;
}

class GetCardMallGoodsListResponseDataListProduct
    with JsonConvert<GetCardMallGoodsListResponseDataListProduct> {
  String? code;
  int? id;
  String? typeCode;
}

class GetCardMallGoodsListResponseDataListMerchant
    with JsonConvert<GetCardMallGoodsListResponseDataListMerchant> {
  String? code;
  double? lng;
  List<String>? bgUrls;
  String? name;
  int? id;
  int? userId;
  double? lat;
}

class GetCardMallGoodsListResponseDataListInRewardEventProduct
    with JsonConvert<GetCardMallGoodsListResponseDataListInRewardEventProduct> {
  String? skuProperties;
  int? bonus;
  int? managerBonus;
  int? discountPrice;
}
