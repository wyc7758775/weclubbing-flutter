import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///个人收藏response
class MyCollectionResponseEntity with JsonConvert<MyCollectionResponseEntity> {
  // late dynamic orderKey;
  // late dynamic orderSort;
  ///状况??
  late String condition;
  // late dynamic filterKey;
  // late dynamic filter;
  // late dynamic extend;

  ///行数
  late int count;

  ///列表
  @JSONField(name: "list")
  late List<MyCollectionResponseList> xList;

  ///页码
  late int index;

  ///页码
  late int limit;

  ///页码
  late int page;

  ///首先禁用
  late bool firstDisable;

  ///上一页 禁用
  late bool prevDisable;

  ///下一页 禁用
  late bool nextDisable;

  ///最后禁用
  late bool lastDisable;

  ///跳转使能
  late bool jumpEnable;

  ///跳转禁用
  late bool jumpDisable;
  // late dynamic searchValue;
}

///内容列表
class MyCollectionResponseList with JsonConvert<MyCollectionResponseList> {
  // late dynamic id;
  ///code
  String? code;

  ///类型  0企业 1商品 3动态
  int? type;

  ///商家code
  String? storeCode;

  ///商家名
  String? storeName;

  ///商家图片
  String? storeImg;

  ///？？？
  String? bg;

  ///创建时间
  int? createdTime;

  ///内容代码  ？？？
  String? contentCode;

  ///我的收藏响应列表信息
  MyCollectionResponseListInfo? info;

  ///类型名
  String? typeName;
}

///info
class MyCollectionResponseListInfo
    with JsonConvert<MyCollectionResponseListInfo> {
  ///
  String? fileJson;

  ///
  int? merchantStatus;

  ///
  MyCollectionResponseListInfoEventInfo? eventInfo;

  ///
  String? code;

  ///
  int? minPrice;

  ///
  int? productStatus;

  ///
  int? maxPrice;

  ///
  String? title;

  ///
  String? url;

  ///
  String? productTypeCode;

  ///
  int? status;

  ///
  String? typeCode;

  ///
  String? description;

  ///
  List<String>? fileUrls;

  ///
  String? json;

  ///
  String? id;

  ///
  String? tagCode;

  ///
  double? lng;

  ///
  int? hidden;

  ///
  int? hotRankProvince;

  ///
  int? hot;

  ///
  String? tagName;

  ///
  int? hotRankCountry;

  ///
  List<String>? bgs;

  ///
  int? hotRankLocal;

  ///
  int? tagRankLocal;

  ///
  int? tagRankProvince;

  ///
  String? name;

  ///
  int? tagRankCountry;

  ///
  double? lat;

  ///
  int? liveStatus;
}

// class MyCollectionResponseListInfo
//     with JsonConvert<MyCollectionResponseListInfo> {
//   String? fileJson;
//
//   ///
//   int? merchantStatus;
//
//   ///
//   MyCollectionResponseListInfoEventInfo? eventInfo;
//
//   ///
//   String? code;
//
//   ///
//   int? minPrice;
//
//   ///
//   int? productStatus;
//
//   ///
//   int? maxPrice;
//
//   ///
//   String? title;
//
//   ///
//   String? url;
//
//   ///
//   String? productTypeCode;
//
//   ///
//   int? status;
//
//   ///
//   String? typeCode;
//
//   ///
// }

class MyCollectionResponseListInfoEventInfo
    with JsonConvert<MyCollectionResponseListInfoEventInfo> {
  late int id;
  late String code;
  late String title;
  // late dynamic description;
  // late dynamic tagCode;
  // late dynamic tagName;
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
  // late dynamic startTime;
  // late dynamic endTime;
  late MyCollectionResponseListInfoEventInfoProduct product;
  late MyCollectionResponseListInfoEventInfoMerchant merchant;
  // late dynamic onshelf;
  // late dynamic modifiedTime;
  late String statusName;
  late String typeCodeName;
  late String statusStr;
  late String maxPriceYuan;
  late String minPriceYuan;
}

class MyCollectionResponseListInfoEventInfoProduct
    with JsonConvert<MyCollectionResponseListInfoEventInfoProduct> {
  late String code;
  late int id;
  late String typeCode;
}

class MyCollectionResponseListInfoEventInfoMerchant
    with JsonConvert<MyCollectionResponseListInfoEventInfoMerchant> {
  late String code;
  late double lng;
  late List<String> bgUrls;
  late String name;
  late int id;
  late int userId;
  late double lat;
}
