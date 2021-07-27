import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class CompanyGoods with JsonConvert<CompanyGoods> {
	late dynamic orderKey;
	late dynamic orderSort;
	late String condition;
	late dynamic filterKey;
	late dynamic filter;
	late dynamic extend;
	late int count;
	@JSONField(name: "list")
	late List<CompanyGoodsList> xList;
	late int index;
	late int limit;
	late int page;
	late bool jumpEnable;
	late bool jumpDisable;
	late bool firstDisable;
	late bool prevDisable;
	late bool nextDisable;
	late bool lastDisable;
	late dynamic searchValue;
}

class CompanyGoodsList with JsonConvert<CompanyGoodsList> {
	late int id;
	late String code;
	late String title;
	late String description;
	late dynamic tagCode;
	late dynamic tagName;
	late String typeCode;
	late String addressType;
	late String fileJson;
	late int lng;
	late int lat;
	late int maxPrice;
	late int minPrice;
	late int total;
	late int totalNum;
	late int status;
	late dynamic storeCode;
	late int startTime;
	late int endTime;
	late int bonus;
	late CompanyGoodsListProduct product;
	late CompanyGoodsListMerchant merchant;
	late dynamic onshelf;
	late int modifiedTime;
	late dynamic introduce;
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
	late dynamic address;
	late int sort;
	late dynamic travelEventType;
	late dynamic travelEventTypeName;
	late dynamic estateInfo;
	late int hot;
	late dynamic distance;
	late int hasShareBonus;
	late String maxPriceYuan;
	late String minPriceYuan;
	late String typeCodeName;
	late String statusName;
	late int weightTotal;
}

class CompanyGoodsListProduct with JsonConvert<CompanyGoodsListProduct> {
	late String code;
	late int id;
	late String typeCode;
	late int status;
}

class CompanyGoodsListMerchant with JsonConvert<CompanyGoodsListMerchant> {
	late String code;
	late double lng;
	late List<String> bgUrls;
	late String name;
	late int id;
	late int userId;
	late double lat;
}
