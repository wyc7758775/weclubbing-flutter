/// create by 韦斌 on 2021/9/29 10:24
/// 说明: 我的名片-api
class MyCardApi {
  /// 获取我的名片列表
  static String getMyCardList =
      "/remote/biz/user/merchant/clerk/mine/listByFilter";

  /// 名片直播列表
  static String getCardLive = "/remote/merchantClerkLive/getLiveMerchantList";

  /// 获取自己名片中的旗下精英
  static String getMyCardElite = "/remote/biz/user/merchant/clerk/user/count";

  /// 自己的名片详情
  static String getMyCardInfoUrl = "/remote/biz/user/merchant/clerk/mine/info";

  /// 编辑我的名片信息
  static String editMyCardInfo = "/remote/biz/user/merchant/clerk/mine/info";

  /// 其他名片详情
  static String getOtherCardInfoUrl = "/remote/biz/user/merchant/clerk/info";

  /// 获取名片签名列表
  static String getCardSignatureList =
      "/remote/biz/user/clerk/template/list/mine";

  /// 名片签名删除
  static String delCardSignature = "/remote/biz/user/clerk/template/del";

  /// 名片签名新增
  static String addCardSignature = "/remote/biz/user/clerk/template/add";

  /// 获取前10个浏览用户
  static String getBrowseByClerkIdUrl =
      "/remote/biz/clerkbrowsingrel/getRecordsByClerkId";

  /// 获取用户分享信息
  static String getUserShare = "/remote/biz/usershare/get";

  /// 名片商城
  static String getFasteventInrewardPage = "/order/fastevent/inrewardPage";

  /// 获取所有名片模板
  static String getStyleAll = "/remote/biz/clerk/style/getStyleAll";

  /// 获取我的名片的行业列表
  static String getClerkTagCodeList =
      "/remote/biz/user/merchant/clerk/getClerkTagCodeList";

  /// 删除名片
  static String delClerkUrl = "/remote/biz/user/merchant/clerk/del";

  /// 获取当前名片当前收藏的状态
  static String getStatusInCheckFollow =
      '/remote/biz/clerkusermerchantrel/checkFollow';

  /// 更新名片收藏状态
  static String addFollowStatus = '/remote/biz/clerkusermerchantrel/add';

  /// 删除名片收藏状态
  static String deleteFollowStatus =
      '/remote/biz/clerkusermerchantrel/deleteByClerkIds';

  /// 获取菜单的自定义名称
  static String getMenuName = '/remote/biz/merchant/config/value/get';

  /// 获取菜单的前后顺序
  static String getMenuSort = '/remote/biz/merchant/config/value/list';

  /// 获取名片详情中的动态列表
  static String getNewsList = '/remote/biz/user/merchant/news/list';

  /// 动态置顶
  static String updateNewsStatusByTopSort =
      '/remote/biz/user/merchant/news/top';

  /// 取消在名片中展示
  static String updateNewsStatusByShow =
      '/remote/biz/user/merchant/news/clerk/cancel';

  /// 获取名片中旗下精英人数
  static String countByParentUserIdAndCode =
      '/remote/biz/user/merchant/clerk/mine/countByParentUserIdAndCode';

  /// 最新选择的名片签名
  static String signContextLatest = '/cloud/clerk/message/template/getNew';

  /// 获取最新的名片模版列表
  static String signContextList = '/remote/biz/user/clerk/template/list/page';

  /// 删除名片
  static String signDelete = '/remote/biz/user/clerk/template/del';

  /// 新增名片模版
  static String signAdd = '/remote/biz/user/clerk/template/add';

  /// 更新最新的名片签名
  static String saveSign = '/cloud/clerk/message/template/edit/status';

  /// 每日海报列表
  static String getDailyPosterList = '/remote/poster/daily/listTemplate';

  /// 每日海报详情
  static String dailyPosterDetail = '/remote/poster/daily/get';

  /// 获取当前需要分享的企业小程序的appId
  static String getWechatAppId = '/remote/biz/merchant/wechat/get/wechat';

  /// 获取管理企业的名片列表
  static String getMerchantListBindClerk = '/cloud/clerk/group/getClerkList';

  /// 识别照片 return解析名片信息
  static String aliyunBusinessCard = '/remote/aliyun/businessCard';

  /// 旗下精英
  static String getMerchantClerkList = '/remote/biz/user/merchant/clerk/list';

  /// 获取自己的所有名片
  static String getClerkListByMine =
      '/remote/biz/user/merchant/clerk/mine/list_status';

  /// 提出交换名片
  static String updateExchangeClerkApply =
      '/remote/biz/clerkusermerchantrel/exchangeClerkApply';

  /// 获取合伙人的数据
  static String getPartnerInfo = '/order/teamManage/team/partnerInfo';

  /// 获取合伙人的商品列表
  static String getProductListBySelfTeam =
      '/order/teamManage/team/listProducts';

  /// 获取合伙人的销售订单列表
  static String getSellListBySelfTeam = '/order/teamManage/team/listOrders';

  /// 允许合伙人互看名片
  static String postMerchantEditItem = '/remote/biz/user/merchant/edit/item';

  /// 允许合伙人修改职位名称
  static String postMerchantConfigValueSet =
      '/remote/biz/merchant/config/value/set';
}
