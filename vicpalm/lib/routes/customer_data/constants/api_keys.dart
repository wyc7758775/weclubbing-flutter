/// 接口字段集
class CustomerDataApiKeys {
  /// 获取客户数据统计
  static const String getCustomerDataStatistics =
      '/remote/radar/merchant/customer/overview';

  /// 获取客户数据统计柱状图
  static const String getCustomerDataStatisticsOfLineChart =
      '/remote/radar/merchant/getOrderChartLine';

  /// 获取商家合伙人列表
  static const String getMerchantClerkList = '/remote/radar/clerk/clerkList';

  /// 获取商家代理商列表
  static const String getMerchantAgentList = '/remote/radar/merchant/agentList';

  /// 获取商家客户列表
  static const String getMerchantCustomerList =
      '/remote/radar/merchant/merchantCustomerList';

  /// 获取合伙人客户列表
  static const String getClerkCustomerList =
      '/remote/radar/clerk/clerkCustomerList';
}
