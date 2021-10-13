///  wzj 2021/9/26 14:36
///
class AddressApi {
  ///  获取用户地址列表
  static const String addressList = '/order/customeraddress/list';

  /// 刪除用戶地址
  static const String addressDel = "/order/customeraddress/del";

  /// 新增用户地址/编辑
  static const String saveAddress = "/order/customeraddress/save";

  /// 获取34省
  static const String cityList = "/remote/city/list";

  ///  通过省code 获取子项
  static const String provinceChildren = "/order/city/childrenAll";

  /// create by 韦斌 on 2021/9/27 11:21
  /// 说明: 获取城市子列表-获取(区或者县)的列表
  static const String getCityChildren = "/order/city/children";

  /// create by 韦斌 on 2021/9/27 11:21
  /// 说明: 获取城市子列表-包括省市县(区)
  static const String getCityChildrenClassification =
      "/order/city/childrenClassification";
}
