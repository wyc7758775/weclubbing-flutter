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
  ///是否选中
  bool isChoose = false;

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
  ///json文件
  String? fileJson;

  ///商家状态
  int? merchantStatus;

  ///活动信息
  MyCollectionResponseListInfoEventInfo? eventInfo;

  ///code
  String? code;

  ///最小价格
  int? minPrice;

  ///产品状态
  int? productStatus;

  ///最大价格
  int? maxPrice;

  ///标题
  String? title;

  /// 路径
  String? url;

  ///产品类型代码
  String? productTypeCode;

  ///状态
  int? status;

  ///类型代码
  String? typeCode;

  ///描述
  String? description;

  ///文件链接
  List<String>? fileUrls;

  ///json
  String? json;

  ///id
  String? id;

  ///标签代码
  String? tagCode;

  ///经纬度
  double? lng;

  ///隐藏？
  int? hidden;

  ///热门排名省
  int? hotRankProvince;

  ///热度
  int? hot;

  ///标签名
  String? tagName;

  ///热门排名国家
  int? hotRankCountry;

  ///编辑图片列表
  List<String>? bgs;

  ///热门 排名 本地
  int? hotRankLocal;

  ///标签排名本地
  int? tagRankLocal;

  ///标签 排名 省
  int? tagRankProvince;

  ///名字
  String? name;

  ///标签 排名 国家
  int? tagRankCountry;

  ///经纬度
  double? lat;

  ///直播状态
  int? liveStatus;
}

///商品类型独有属性  使用前先判断
class MyCollectionResponseListInfoEventInfo
    with JsonConvert<MyCollectionResponseListInfoEventInfo> {
  ///id
  late int id;

  ///code
  late String code;

  ///标题
  late String title;
  // late dynamic description;
  // late dynamic tagCode;
  // late dynamic tagName;

  ///类型code
  late String typeCode;

  ///地址类型
  late String addressType;

  ///文件json
  late String fileJson;

  ///经纬度
  late double lng;

  ///经纬度
  late double lat;

  ///最大价格
  late int maxPrice;

  ///最小价格
  late int minPrice;

  ///全部的？
  late int total;

  ///总数
  late int totalNum;

  ///状态
  late int status;
  // late dynamic startTime;
  // late dynamic endTime;

  ///商品信息
  late MyCollectionResponseListInfoEventInfoProduct product;

  ///商家信息
  late MyCollectionResponseListInfoEventInfoMerchant merchant;
  // late dynamic onshelf;
  // late dynamic modifiedTime;

  ///状态名称
  late String statusName;

  ///类型名  （全民赚佣）
  late String typeCodeName;

  ///状态String
  late String statusStr;

  ///最大价格单位元
  late String maxPriceYuan;

  ///最小价格单位元
  late String minPriceYuan;
}

///商品信息
class MyCollectionResponseListInfoEventInfoProduct
    with JsonConvert<MyCollectionResponseListInfoEventInfoProduct> {
  ///商品code
  late String code;

  ///商品id
  late int id;

  ///商品类型
  late String typeCode;
}

///商家信息
class MyCollectionResponseListInfoEventInfoMerchant
    with JsonConvert<MyCollectionResponseListInfoEventInfoMerchant> {
  ///商家code
  late String code;

  ///经纬度
  late double lng;

  ///背景图片列表
  late List<String> bgUrls;

  ///名字
  late String name;

  ///id
  late int id;

  ///用户id
  late int userId;

  ///经纬度
  late double lat;
}
