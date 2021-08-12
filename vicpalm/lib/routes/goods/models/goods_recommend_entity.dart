import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///掌创推荐商品列表返回值
class GoodsRecommendEntity with JsonConvert<GoodsRecommendEntity> {
  // late dynamic orderKey;
  // late dynamic orderSort;
  late String condition;
  // late dynamic filterKey;
  // late dynamic filter;
  // late dynamic extend;
  late int count;
  @JSONField(name: "list")
  late List<GoodsRecommendList> xList;
  late int index;
  late int limit;
  late int page;
  late bool jumpEnable;
  late bool jumpDisable;
  late bool firstDisable;
  late bool prevDisable;
  late bool nextDisable;
  late bool lastDisable;
  // late dynamic searchValue;
}

///掌创推荐商品列表实体
class GoodsRecommendList with JsonConvert<GoodsRecommendList> {
  late int id;
  late String code;
  late String title;
  late String description;
  late String tagCode;
  late String tagName;
  late String typeCode;
  late String addressType;
  late String fileJson;
  late double lng;
  late double lat;
  late int maxPrice;
  late int minPrice;
  late int total;
  late int totalNum;
  late int status;
  // late dynamic storeCode;
  late int startTime;
  late int endTime;
  late int bonus;
  late GoodsRecommendListProduct product;
  late GoodsRecommendListMerchant merchant;
  // late dynamic onshelf;
  late int modifiedTime;
  // late dynamic introduce;
  late int weightVideo;
  late int weightMerchantType;
  late int weightTypeCode;
  late int weightManual;
  late int weightBrower;
  late int weightTime;
  late int weightSale;
  late int weightTimeC;
  late int weightSaleC;
  late int numPerUser;
  // late dynamic address;
  late int sort;
  // late dynamic travelEventType;
  // late dynamic travelEventTypeName;
  // late dynamic estateInfo;
  late int hot;
  // late dynamic distance;
  late int hasShareBonus;
  late String statusName;
  late String typeCodeName;
  late String maxPriceYuan;
  late String minPriceYuan;
  late int weightTotal;
}

class GoodsRecommendListProduct with JsonConvert<GoodsRecommendListProduct> {
  late String code;
  late int id;
  late String typeCode;
  late int status;
}

class GoodsRecommendListMerchant with JsonConvert<GoodsRecommendListMerchant> {
  late String code;
  late double lng;
  late List<String> bgUrls;
  late String name;
  late int id;
  late int userId;
  late double lat;
}
