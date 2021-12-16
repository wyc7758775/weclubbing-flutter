/// create by 韦斌 on 2021/9/27 14:59
/// 说明: 我的推广接口
class PromoteApi {
  /// ----------
  /// 成为推广人
  /// ----------

  /// 成为推广人
  static String createPromoterApi = "/remote/biz/promoter/relation/user";

  /// ----------
  /// 收益提现
  /// ----------

  /// 用户验证
  static String getPersonalCert = "/remote/personal/cert/find";

  /// 获取用户金额
  static String getSettlementSum = "/remote/settlement/sum";

  /// 查询对公银行卡
  static String getMerchantBankCard = "/remote/bankcard/merchantBankCard";

  /// 待收入列表
  static String getIncomePage = "/remote/biz/user/income/page/list";

  /// 收入统计
  static String getIncomeCount = "/remote/biz/user/income/count";

  /// 获取用户验证清单
  static String getCertList = "/remote/personal/cert/list";

  /// 统计信用号绑定次数
  static String getCountCreditCode = "/remote/personal/cert/countCreditCode";

  /// 上传认证信息
  static String certSave = "/remote/personal/cert/saves";

  /// ----------
  /// 推广管理
  /// ----------

  /// 获取我的个人代理信息
  static String getAgentPartnerStatus =
      "/remote/biz/user/agent/partner/mine/status";

  /// 获取推广人城市列表
  static String getPromoterRelationCityList =
      "/remote/biz/promoter/relation/user/city/list";

  /// 获取用户统计信息
  static String getPromoterRelationUserInfo =
      "/remote/biz/promoter/relation/user/info";

  /// 获取用户推广企业列表
  static String getPromoterRelationTagList =
      "/remote/biz/promoter/relation/user/tag/list";

  /// 获取用户已推广的分类
  static String getPromoterRelationMerchantCount =
      "/remote/biz/promoter/relation/user/merchant/count";

  /// 获取用户推广企业列表
  static String getPromoterRelationMerchantList =
      "/remote/biz/promoter/relation/user/merchant/list";

  /// ***************
  /// 过期企业
  /// ***************

  /// 获取过期企业管理
  static String getExpireMineUrl =
      "/remote/biz/user/merchant/query/merchant/expire/mine";

  /// ***************
  /// 代理团队
  /// ***************

  /// 获取用户团队统计信息
  static String getUserTeamInfoUrl =
      "/remote/biz/promoter/relation/user/team/info";

  /// 获取用户的团队数量(个人推广,推广员)
  static String getUserTeamCountUrl =
      "/remote/biz/promoter/relation/user/team/count";

  /// 获取用户团队列表(个人代理,推广员)
  static String getUserTeamListUrl =
      "/remote/biz/promoter/relation/user/team/list";

  /// ********************
  /// 代理人/推广员详情
  /// ********************

  /// 获取下级用户团队统计信息
  static String getUserLowerInfoUrl =
      "/remote/biz/promoter/relation/user/lower/info";

  /// 获取用户推广的分类
  static String getUserTagListUrl =
      "/remote/biz/promoter/relation/user/tag/list";

  /// 获取用户已推广的城市
  static String getUserCityListUrl =
      "/remote/biz/promoter/relation/user/city/list";

  /// 获取用户推广企业列表
  static String getUserMerchantCountUrl =
      "/remote/biz/promoter/relation/user/merchant/count";

  /// 获取下级用户的团队数量(个人代理,推广员)
  static String getUserLowerTeamCountUrl =
      "/remote/biz/promoter/relation/user/lower/team/count";

  /// 获取用户推广企业列表
  static String getUserMerchantListUrl =
      "/remote/biz/promoter/relation/user/merchant/list";

  /// 代理人详情-旗下推广员
  static String getUserLowerTeamListUrl =
      "/remote/biz/promoter/relation/user/lower/team/list";

  /// 保存请求参数,参数随便添加
  static String getParamsSaveUrl = "/remote/biz/params/save";

  /// 生成小程序二维码
  static String getWxmlQrcodeMapUrl = "/remote/wechat/wxmlQrcodeMap";
}
