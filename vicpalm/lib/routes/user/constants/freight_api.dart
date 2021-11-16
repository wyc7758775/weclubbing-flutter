///
class FreightApi {
  ///  添加物流模板
  static const String addFreight = "/order/logisticstemple/addTemplate";

  ///  更新物流模板
  static const String updateFreight = "/order/logisticstemple/update";

  ///  删除运费模板前查询受影响的货源数量
  static const String beforeDelFreight = "/order/logisticstemple/beforeDel";

  ///  删除运费模板前查询受影响的货源数量
  static const String delete = "/order/logisticstemple/delete";

  ///  查询物流模板相关商品
  static const String storePage = "/order/product/storePage";

  /// 根据商品物流模板ID获取物流模板详情
  static const String logisticsTempleInfo = "/order/logisticstemple/info";

  /// 根据商品物流模板ID获取物流模板详情
  static const String logisticsProTempleInfo =
      "/order/logisticstemple/getProLogisticsInfo";
}
