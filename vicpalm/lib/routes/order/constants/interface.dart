/// 订单列表种类
enum OrderBelongToType {
  /// 用户订单
  user,

  /// 商家订单
  business,
}

/// 订单当前的状态类别
enum OrderStatusType {
  /// 全部订单
  all,

  /// 待支付
  pay,

  /// 待核销
  service,

  /// 待发货
  tracking,

  /// 待收货
  receiving,

  /// 售后
  after,

  /// 已经完成的订单
  finish
}

/// 用户订单的按钮编号
enum OrderButtonInUser {
  /// 为空
  emptyView,

  /// 联系用户
  imUser,

  /// 联系商家
  imMerchant,

  /// 删除
  delete,

  /// 待支付
  pay,

  /// 取消订单
  cancel,

  /// 展示核销二维码
  showQr,

  /// 确定收货
  affirmReceipt,

  /// 上传凭证
  evidence,

  /// 修改物流单号
  updateEvidence,

  /// 退款被扣除违约金
  damage,

  /// 该定金商品不可退款
  payment,
}

/// 商家订单按钮编号
enum OrderButtonInMerchant {
  /// 为空
  emptyView,

  /// 用户待支付
  pay,

  /// 扫码核销/手动输入核销
  checkQr,

  /// 签收
  signIn,

  /// 发货
  consignment,

  /// 输入串码
  inputCode,

  /// 删除
  delete,

  /// 上传寄回凭证
  upAfter,

  /// 同意售后
  agreeAfter,

  /// 拒绝售后
  rejectAfter,

  /// 确认受到退货
  confirmGet,

  /// 联系买家
  imUser,

  /// 联系代理
  imAgent,

  /// 联系厂家
  imStore
}

/// 发货 - 核销 的入口key值
enum OrderConsignmentPageType {
  /// 发货 填写物流单号
  consignment,

  /// 收入输入核销码
  checkQr,

  /// 售后退货填写物流地址
  afterConsignment
}

/// 订单联系人的对象
enum OrderImTargetType {
  /// 个人
  user,

  /// 厂家
  store,

  /// 代理k
  agent
}

/// 订单详情中商品旁白的按钮
enum OrderDetailProductButton {
  ///
  none,

  /// 发起售后
  after,

  /// 取消售后申请
  cancle,
}
