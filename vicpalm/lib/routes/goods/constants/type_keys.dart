/// 类型状态字段
class TypeKeys {
  /// 该商品状态正常
  static const String checkOk = 'checkOk';

  /// 该商品已下架
  static const String outOfStock = 'outOfStock';

  /// 该商品已过期
  static const String pastDue = "pastDue";

  /// 该商品已失效
  static const String invalid = "invalid";

  /// 企业被影藏，商品失效
  static const String merchantHidden = "merchantHidden";

  /// 库存数量不足
  static const String lackStock = "lackStock";

  /// 该类型只支持预览,不支持购买
  static const String typeInvalid = "typeInvalid";
}
