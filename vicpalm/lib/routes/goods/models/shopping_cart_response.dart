import 'package:json_annotation/json_annotation.dart';

part 'shopping_cart_response.g.dart';

///购物车返回
@JsonSerializable()
class ShoppingCartResponse extends Object {
  /// 返回结果
  bool result;

  ///返回code
  String resultCode;

  /// 返回信息
  String message;

  /// 返回数据
  List<Data>? data;

  ///构造
  ShoppingCartResponse(
    // ignore: avoid_positional_boolean_parameters
    this.result,
    this.resultCode,
    this.message,
    this.data,
  );

  ///序列化
  factory ShoppingCartResponse.fromJson(Map<String, dynamic> srcJson) =>
      _$ShoppingCartResponseFromJson(srcJson);

  ///序列化
  Map<String, dynamic> toJson() => _$ShoppingCartResponseToJson(this);
}

///店铺数据
@JsonSerializable()
class Data extends Object {
  ///店铺code
  String? storeCode;

  ///店铺名
  String? storeName;

  ///店铺图片
  String? storePic;

  ///长度
  int? count;

  ///商品集
  List<Items>? items;

  ///构造
  Data(
    this.storeCode,
    this.storeName,
    this.storePic,
    this.count,
    this.items,
  );

  ///序列化
  factory Data.fromJson(Map<String, dynamic> srcJson) =>
      _$DataFromJson(srcJson);

  ///序列化
  Map<String, dynamic> toJson() => _$DataToJson(this);
}

///商品
@JsonSerializable()
class Items extends Object {
  ///商品id
  String? id;

  ///商品code
  String? code;

  ///上架code
  String? onshelfCode;

  ///
  String? eventCode;

  ///商品名
  String? eventName;

  ///商品图片
  String? eventFileJson;

  ///类型code
  String? typeCode;

  ///产品类型code
  String? productTypeCode;

  ///价格 单位分
  int? price;

  ///sku特性
  String? skuProperties;

  ///数量
  String? num;

  ///sku名字
  String? skuName;

  ///状态
  int? status;

  ///库存
  int? stock;

  ///地址类型
  String? addressType;

  ///产品代码
  String? productCode;

  ///优惠券
  List<dynamic>? coupons;

  ///产品类型代码名称
  String? productTypeCodeName;

  ///类型名
  String? typeName;

  ///构造
  Items(
    this.id,
    this.code,
    this.onshelfCode,
    this.eventCode,
    this.eventName,
    this.eventFileJson,
    this.typeCode,
    this.productTypeCode,
    this.price,
    this.skuProperties,
    this.num,
    this.skuName,
    this.status,
    this.stock,
    this.addressType,
    this.productCode,
    this.coupons,
    this.productTypeCodeName,
    this.typeName,
  );

  ///序列化
  factory Items.fromJson(Map<String, dynamic> srcJson) =>
      _$ItemsFromJson(srcJson);

  ///序列化
  Map<String, dynamic> toJson() => _$ItemsToJson(this);
}
