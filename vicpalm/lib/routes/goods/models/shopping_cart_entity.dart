import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_coupons_entity.dart';

///购物车实体
class ShoppingCartEntity with JsonConvert<ShoppingCartEntity> {
  ///商家code
  late String? storeCode;

  ///商家名
  late String? storeName;

  ///商家头像
  late String? storePic;

  ///商品数量
  late int? count;

  ///商品列表
  late List<ShoppingCartItems> items;

  /// 是否选中
  bool isChoose = false;

  /// 物流商品
  List<ShoppingCartItems> logisticsItems = [];

  /// 到店商品
  List<ShoppingCartItems> serviceItems = [];

  /// 虚拟商品
  List<ShoppingCartItems> virtualItems = [];

  /// 定金商品
  List<ShoppingCartItems> depositItems = [];

  /// 生鲜商品
  List<ShoppingCartItems> freshItems = [];
}

///商品Item
class ShoppingCartItems with JsonConvert<ShoppingCartItems> {
  ///商品ID
  late String? id;

  ///商品code
  late String? code;

  ///上架code
  late String? onshelfCode;

  ///商品名
  late String? eventName;

  ///商品code
  late String? eventCode;

  ///商品图
  late String? eventFileJson;

  /// 不知道是啥 universalRebate
  late String? typeCode;

  /// 不知道是啥 logistics
  late String? productTypeCode;

  ///活动地址
  String? eventAddress;

  ///价格
  late int? price;

  ///SKU
  late String? skuProperties;

  ///数量
  late String? num;

  ///SKU名
  late String? skuName;

  ///关联code
  String? refUserCode;

  ///状态
  late int? status;

  ///库存
  late int? stock;

  ///重量
  late int? weight;

  ///地址类型
  late String? addressType;

  ///产品code
  late String? productCode;

  ///不知道是啥
  late int? numPerUser;

  ///自动完成时间
  late int? autoFinishTime;

  ///活动截止时间
  int? eventEndTime;

  ///优惠券列表
  List<GoodsCouponsEntity>? coupons;

  ///产品类型代码名称  物流 到店
  late String? productTypeCodeName;

  ///类型名  玩法全民赚佣
  late String? typeName;

  ///到店地址
  late String? eventAddr;

  ///到店经纬度
  late String? eventLng;

  ///到店经纬度
  late String? eventLat;

  /// 是否选中
  bool isChoose = false;

  /// 商家code,后面赋值，不是服务器返回
  String? storeCode;
}

///event
class ShoppingEventItems with JsonConvert<ShoppingEventItems> {
  ///经度
  late String? lng;

  ///纬度
  late String? lat;

  ///地址
  late String? address;

  ///省名称
  late String? provinceName;

  ///省code
  late String? provinceCode;

  ///城市名
  late String? cityName;

  /// 城市code
  late String? cityCode;

  /// 地区名
  late String? areaName;

  ///地区code
  late String? areaCode;

  ///电话号码
  late String? phone;

  ///到店人
  late String? linkman;

  ///企业code
  late String? storeCode;
}
