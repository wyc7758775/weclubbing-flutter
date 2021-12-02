import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 首页商品列表数据项
class GetProductListResponseData with JsonConvert<GetProductListResponseData> {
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
  List<HomeProductModel>? xList;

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
}

///
class HomeProductModel with JsonConvert<HomeProductModel> {
  ///
  int? id;

  ///
  String? code;

  ///
  String? title;

  ///
  String? description;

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
  int? status;

  ///
  // dynamic? storeCode;
  ///
  int? startTime;

  ///
  int? endTime;

  ///
  int? bonus;

  ///
  GetProductListResponseDataListProduct? product;

  ///
  GetProductListResponseDataListMerchant? merchant;

  ///
  // dynamic? onshelf;
  ///
  int? modifiedTime;

  ///
  // dynamic? introduce;
  ///
  int? weightVideo;

  ///
  int? weightMerchantType;

  ///
  int? weightTypeCode;

  ///
  int? weightManual;

  ///
  int? weightBrower;

  ///
  int? weightTime;

  ///
  int? weightSale;

  ///
  int? weightTimeC;

  ///
  int? weightSaleC;

  ///
  int? numPerUser;

  ///
  // dynamic? address;
  ///
  int? sort;

  ///
  // dynamic? travelEventType;
  ///
  // dynamic? travelEventTypeName;
  ///
  // dynamic? estateInfo;
  ///
  String? maxPriceYuan;

  ///
  String? minPriceYuan;

  ///
  String? typeCodeName;

  ///
  String? statusName;

  ///
  int? weightTotal;

  /// 为选择海报商品增加字段，是否选中
  bool? isChoose = false;
}

///
class GetProductListResponseDataListProduct
    with JsonConvert<GetProductListResponseDataListProduct> {
  ///
  String? code;

  ///
  int? id;

  ///
  String? typeCode;

  ///
  int? status;
}

///
class GetProductListResponseDataListMerchant
    with JsonConvert<GetProductListResponseDataListMerchant> {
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
}
