///分享路径

class SharePathKeys {
  /// "merchant" 企业
  /// "clerk" 名片
  /// "dynamic" 动态
  /// "clerkShop" 名片商城
  /// "product" 商品
  /// "pushLive" 直播推流
  /// "pullLive" 直播观看
  /// "temporaryClerk" 空名片
  /// "invite" 邀请合伙人
  static final miniPath = <String, String>{
    "shopMerchant": "pages/transfer/index",
    'estateMerchant': 'pages/tabBar_index/business_homepage/business_homepage',
    "clerk": "pages/transfer/index",
    "dynamic": "pages/transfer/index",
    "clerkShop": "pages/transfer/index",
    "shopProduct": "pages/transfer/index",
    'estateProduct': 'pages/tabBar_index/business_detail/business_detail',
    'estateLayout': 'estatePackage/pages/houseLayout/houseLayout',
    "pushLive": "pages/transfer/index",
    "pullLive": "pages/transfer/index",
    "temporaryClerk": "pages/transfer/index",
    "invite": "pages/transfer/index",
    'preShow': 'livePackage/pages/liveInfo/liveInfo',
    'learning': 'pages/tabBar_user_center/learning_garden/learning_garden',
    'settleIn365': 'pages/transfer/index',
    'settleInExclusive': 'pages/transfer/index',
  };

  ///小程序页面pagekey
  static final miniPageKeys = <String, String>{
    "shopMerchant": "merchantHome",
    'estateMerchant': "index",
    "clerk": "businessCardDetail",
    "dynamic": "dynamicDetails",
    "clerkShop": "businessCardDetail",
    "shopProduct": "goodsDetail",
    'estateProduct': "goodsDetail",
    'estateLayout': "",
    "pushLive": "liveRoom",
    "pullLive": "liveRoom",
    "temporaryClerk": "learningCorner",
    "invite": "applyPartner",
    'preShow': "",
    'learning': "learningCorner",
    'settleIn365': "edit365",
    'settleInExclusive': "exclusiveSettled",
  };

  ///小程序配置，就是分享跳转独立小程序的
  static final miniConfigKey = <String, String>{
    "shopMerchant": "home",
    'estateMerchant': "home",
    "clerk": "clerk",
    "dynamic": "news",
    "clerkShop": "clerk",
    "shopProduct": "event",
    'estateProduct': "event",
    "pushLive": "live",
    "pullLive": "live",
    "temporaryClerk": "clerk",
    "invite": "",
    'preShow': "",
    'learning': "",
    'settleIn365': "",
    'settleInExclusive': "",
  };

  ///三码合一路径
  static final qrCodeConfig = <String, String>{
    "shopMerchant": "https://www.vicpalm.com/codeRules/home_life/c",
    'estateMerchant': "https://www.vicpalm.com/codeRules/home_life/c",
    "clerk": "https://www.vicpalm.com/codeRules/card_show_life/",
    "dynamic": "",
    "clerkShop": "https://www.vicpalm.com/codeRules/clerk_shop_life/c",
    "shopProduct": "",
    'estateProduct': "",
    "pushLive": "",
    "pullLive": "",
    "temporaryClerk": "https://www.vicpalm.com/codeRules/card_show_life/",
    "invite": "https://www.vicpalm.com/codeRules/clerk_apply_life/d",
    'preShow': "",
    'learning': "",
    "promoter": "https://www.vicpalm.com/codeRules/promoters_life/d",
    "settleIn365": "",
    'settleInExclusive': "",
  };

  ///是否强制需要userCode,一定需要的话就一定要处理
  static final requireUserCode = <String, bool>{
    "shopMerchant": true,
    'estateMerchant': true,
    "clerk": true,
    "dynamic": false,
    "clerkShop": true,
    "shopProduct": true,
    'estateProduct': true,
    'estateLayout': true,
    "pushLive": true,
    "pullLive": true,
    "temporaryClerk": true,
    "invite": true,
    'preShow': true,
    'learning': false,
    'settleIn365': false,
    'settleInExclusive': false,
  };

  ///普通主页，测试服和正式服
  static final h5ShopMerchant = <String, String>{
    "dev": "http://h5.vicpalm.com/testprojectonline/index",
    "pro": "http://h5.vicpalm.com/weclubbing/index",
  };

  ///房地产主页，测试服和正式服
  static final h5EstateMerchant = <String, String>{
    "dev": "http://h5.vicpalm.com/testprojectonline/index",
    "pro": "http://h5.vicpalm.com/weclubbing/index",
  };

  ///普通商品
  static final h5shopProduct = <String, String>{
    "dev": "http://h5.vicpalm.com/testprojectonline/commodityShare",
    "pro": "http://h5.vicpalm.com/weclubbing/commodityShare",
  };

  ///房地产商品
  static final h5estateProduct = <String, String>{
    "dev": "http://h5.vicpalm.com/testprojectonline/commodityShare",
    "pro": "http://h5.vicpalm.com/weclubbing/commodityShare",
  };

  ///房地产户型
  static final h5estateLayout = <String, String>{
    'dev': 'http://h5.vicpalm.com/testprojectonline/estateType',
    'pro': 'http://h5.vicpalm.com/weclubbing/estateType'
  };

  ///名片
  static final h5Clerk = <String, String>{
    'dev': 'http://h5.vicpalm.com/testprojectonline/cardsIndex',
    'pro': 'http://h5.vicpalm.com/weclubbing/cardsIndex'
  };

  ///品牌商直播
  static final h5PushLive = <String, String>{
    'dev': 'http://h5.vicpalm.com/testprojectonline/flvLive',
    'pro': 'http://h5.vicpalm.com/weclubbing/flvLive'
  };

  ///客户端观看
  static final h5PullLive = <String, String>{
    'dev': 'http://h5.vicpalm.com/testprojectonline/flvLive',
    'pro': 'http://h5.vicpalm.com/weclubbing/flvLive'
  };

  ///动态
  static final h5Dynamic = <String, String>{
    'dev': 'http://h5.vicpalm.com/testprojectonline/dynamic',
    'pro': 'http://h5.vicpalm.com/weclubbing/dynamic'
  };

  ///学习园地
  static final h5Learn = <String, String>{
    'dev': 'https://h5.vicpalm.com/testprojectonline/learningClassify',
    'pro': 'https://h5.vicpalm.com/weclubbing/learningClassify'
  };

  ///预播
  static final h5PreShow = <String, String>{
    'dev': 'http://h5.vicpalm.com/testprojectonline/flvLiveInfo',
    'pro': 'http://h5.vicpalm.com/weclubbing/flvLiveInfo'
  };

  ///学习园地默认图
  static const learnDefaultImg =
      "https://weclubbing.oss-cn-shenzhen.aliyuncs.com/static/miniProgramBusiness/assets/learning_garden.jpg";
}
