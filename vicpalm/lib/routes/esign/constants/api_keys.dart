/// 接口字段集
class EsignApiKeys {
  /// 协议列表接口
  static const String getAgreementList = '/cloud/esign/esign/remote/tow/getAgreementList';

  /// 判断是否可进行下一步签约
  static const String getJudgeStatus = '/cloud/esign/esign/remote/tow/judgeStatus';

  /// 获取个人签署信息
  static const String getPersonSignInfo = '/cloud/esign/esign/remote/tow/person/getSignInfo';

  /// 获取企业签署信息
  static const String getStoreSignInfo = '/cloud/esign/esign/remote/tow/store/getSignInfo';

  /// （企业）创建/修改企业账号并获取签署链接
  static const String storeCreatedOrChangeFlow = '/cloud/esign/esign/remote/tow/store/createdOrChangeFlow';

  /// （个人）创建/修改个人账号/获取签署链接
  static const String personCreatedOrChangeFlow = '/cloud/esign/esign/remote/tow/person/createdOrChangeFlow';
}
