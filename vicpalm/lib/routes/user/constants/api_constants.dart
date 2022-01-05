///
class ApiProfit {
  /// 获取用户结算金额
  static const String settlementSum = '/remote/settlement/sum';

  /// 获取用户认证状态
  static const String userCert = '/remote/personal/cert/find';

  /// 获取银行卡列表
  static const String bankCardList = '/remote/bankcard/list';

  /// 解绑银行卡
  static const String bankCardDel = '/remote/bankcard/del';

  /// 是否已设置支付密码
  static const String havePin = "/remote/personal/havePin";

  /// 验证支付密码
  static const String checkPin = "/remote/personal/checkPin";

  /// 绑定银行卡
  static const String bankCardAdd = "/remote/bankcard/save";

  /// 绑定对公银行卡
  static const String companyBankCardAdd =
      "/remote/bankcard/saveCompanyBankCard";

  /// 获取未审核金额列表 收支记录列表
  static const String userSettlements =
      "/remote/fastSettlement/userSettlements";

  /// 根据时间计算出账金额、手续费
  static const String userPayAllSum = "/remote/billout/userPayAllSum";

  /// 获取出账单列表（提现记录）
  static const String billOutsList = "/remote/fastSettlement/billouts";

  /// 获取用户提现总计
  static const String userBillOutSum = "/remote/fastSettlement/userBilloutSum";

  /// 获取未到账列表
  static const String outstandingOrderList =
      "/remote/settlement/getOutstandingOrderList";

  /// 获取用户默认银行卡
  static const String bankCardDefault = "/remote/bankcard/default";

  /// 用户提现
  static const String userPayAll = "/remote/atest/billout/userPayAll";

  /// 企业提现
  static const String merchantPayAll = "/remote/atest/billout/merchantPayAll";

  /// 获取收支统计
  static const String userSettlementSum =
      "/remote/fastSettlement/userSettlementSum";

  ///  身份证识别  IdCardInfo  POST
  static const String scanIdCard = "/remote/aliyun/scanIdcard";

  ///  银行卡识别  POST
  static const String scanBankcard = "/remote/aliyun/scanBankcard";

  ///  城市排行列表
  static const String rankings = "/remote/merchant/list";

  ///  标签树
  static const String tagTree = "/remote/task/tag/tree";

  ///  物流模板使用情况即模板关联的商品
  static const String usage = "/order/logisticstemple/update";

  ///  用户收藏列表
  static const String userCollect = "/remote/userCollect/page";

  ///  用户收藏
  static const String collect = "/remote/userCollect/collect";

  ///  用户取消收藏
  static const String cancelCollect = "/remote/userCollect/cancelCollect";

  ///  获取用户浏览活动页面记录
  static const String getBrowseRecordLists =
      "/order/browsrecord/getBrowseRecordLists";

  ///  清空用户浏览记录
  static const String clearBrowRecord = "/order/browsrecord/clearBrowRecord";

  /// 获取打赏信息
  static const String giftHistory = "/remote/gift/history";

  /// 用户信息统计 获取用户的购物车/收藏夹/浏览记录/会员卡统计
  static const String getStatistics = "/order/statistics/getStatistics";

  /// 获取个人企业功能
  static const String personalMerchantFunction =
      '/remote/personal/info/detail/merchant';

  /// 商家雷达-总店详情概况
  static const String merchantRadarMainStoreSas =
      '/remote/radar/merchant/mainStoreSas';

  /// 图片转换3D全景图
  static const String imageTo3d = '/remote/convert/image/info';

  /// 投诉举报
  static const String promoter = '/remote/biz/service/complaint/handling/add';
}
