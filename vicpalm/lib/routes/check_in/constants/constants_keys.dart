/// 常量
class CheckInConstantsKeys {
  ///企业
  static const String merchantType = 'merchant';
  ///渠道
  static const String channelType = 'channel';
  ///个人
  static const String personalType = 'personal';
  ///公共事务
  static const String officeType = 'office';
  ///品牌旗舰店
  static const String ultimateType = 'ultimate';
  ///智控旗舰店
  static const String mainStoreType = 'mainStore';
  ///智控分店
  static const String branchStoreType = 'branchStore';

  ///各类型企业名称，官方叫法
  static const Map<String, String> checkInTypeNameMap = <String, String>{
    'merchant': '企业',
    'channel': '品牌厂家',
    'personal': '个人商家',
    'office': '公共事务',
    'ultimate': '品牌旗舰店',
    'mainStore': '智控旗舰店',
    'branchStore': '智控分店',
  };
}
