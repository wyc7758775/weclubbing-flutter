/// 订单item上面按钮出现的时机
class OrderButtonsEntity {
  /// 订单的状态
  int status;

  /// logistice service 商品的类别
  String typeCode;

  /// merchant - user 地址到的用户属性
  String addressType;

  /// 是否已经签收？
  int isSigned;

  /// 是否已经发货
  bool trackingNumberExist;

  /// 是否可以退货 1 0
  int returnAble;

  /// 违约金额度
  int damagePrice;

  /// 可能是代理商的code
  String onshelfStoreCode;

  ///
  String storeCode;

  ///
  String merchantCode;

  /// 售后
  dynamic afterSale;

  ///
  OrderButtonsEntity(
      [this.status = 0,
      this.typeCode = 'logistice',
      this.addressType = 'user',
      this.isSigned = 0,
      this.trackingNumberExist = false,
      this.returnAble = 0,
      this.damagePrice = 0,
      this.onshelfStoreCode = '',
      this.storeCode = '',
      this.merchantCode = '',
      this.afterSale]);
}
