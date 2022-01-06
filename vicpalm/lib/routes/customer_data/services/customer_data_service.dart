import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_agent_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_customer_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_statistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_statistics_of_line_chart_entity.dart';
import 'package:dio_http_cache/dio_http_cache.dart';

/// 数据层服务
mixin CustomerDataService {
  /// 获取客户数据统计
  Future<ApiClientResult<CustomerDataStatisticsEntity>?>
      getCustomerDataStatisticsService({
    required String merchantCode,
    // 合伙人查看数据，就必传合伙人的用户id，否则就不传
    String? userId,
    bool forceRefresh = false,
  }) async {
    try {
      final _query = <String, dynamic>{
        'merchantCode': merchantCode,
        'userId': userId,
      };
      final _result = await ApiClient().getResult<CustomerDataStatisticsEntity>(
        path: CustomerDataApiKeys.getCustomerDataStatistics,
        query: _query,
        options: buildCacheOptions(
          const Duration(minutes: 5),
          primaryKey: CustomerDataApiKeys.getCustomerDataStatistics,
          subKey: _query.toString(),
          forceRefresh: forceRefresh,
        ),
      );
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'getCustomerDataStatisticsService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取客户数据统计柱状图
  Future<ApiClientResult<CustomerDataStatisticsOfLineChartEntity>?>
      getCustomerDataStatisticsOfLineChartService({
    required String merchantCode,
    String? type = 'merchant',
    // 合伙人查看数据，就必传合伙人的用户id，否则就不传
    String? userId,
    bool forceRefresh = false,
  }) async {
    try {
      final _query = <String, dynamic>{
        'merchantCode': merchantCode,
        'type': type,
        'customerId': userId,
      };
      final _result =
          await ApiClient().getResult<CustomerDataStatisticsOfLineChartEntity>(
        path: CustomerDataApiKeys.getCustomerDataStatisticsOfLineChart,
        query: _query,
        options: buildCacheOptions(
          const Duration(minutes: 5),
          primaryKey: CustomerDataApiKeys.getCustomerDataStatisticsOfLineChart,
          subKey: _query.toString(),
          forceRefresh: forceRefresh,
        ),
      );
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'getCustomerDataStatisticsOfLineChartService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取商家合伙人列表
  Future<ApiClientResult<CustomerDataCustomerListDataEntity>?>
      getMerchantClerkListService({
    required String merchantCode,
    String orderBy = 'desc',
    String orderValue = 'amount',
    String? role,
    String? parentUserId,
    int index = 1,
    int limit = 10,
    bool cacheable = true,
    bool forceRefresh = false,
  }) async {
    final _query = <String, dynamic>{
      'orderBy': orderBy,
      'orderValue': orderValue,
      'role': role,
      'parentUserId': parentUserId,
      'index': index,
      'limit': limit,
      'cacheable': cacheable,
    };
    try {
      final _result =
          await ApiClient().getResult<CustomerDataCustomerListDataEntity>(
        path: CustomerDataApiKeys.getMerchantClerkList,
        query: _query,
        options: cacheable
            ? buildCacheOptions(
                const Duration(minutes: 5),
                primaryKey: CustomerDataApiKeys.getMerchantClerkList,
                subKey: _query.toString(),
                forceRefresh: forceRefresh,
              )
            : null,
      );
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantClerkListService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取商家代理商列表
  Future<ApiClientResult<CustomerDataAgentListDataEntity>?>
      getMerchantAgentListService({
    required String merchantCode,
    String orderBy = 'desc',
    String orderValue = 'orderCount',
    int index = 1,
    int limit = 10,
    bool cacheable = true,
    bool forceRefresh = false,
  }) async {
    final _query = <String, dynamic>{
      'merchantCode': merchantCode,
      'orderBy': orderBy,
      'orderValue': orderValue,
      'index': index,
      'limit': limit,
    };
    try {
      final _result =
          await ApiClient().getResult<CustomerDataAgentListDataEntity>(
        path: CustomerDataApiKeys.getMerchantAgentList,
        query: _query,
        options: cacheable
            ? buildCacheOptions(
                const Duration(minutes: 5),
                primaryKey: CustomerDataApiKeys.getMerchantAgentList,
                subKey: _query.toString(),
                forceRefresh: forceRefresh,
              )
            : null,
      );
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantAgentListService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取商家客户列表
  Future<ApiClientResult<CustomerDataCustomerListDataEntity>?>
      getMerchantCustomerListService({
    required String merchantCode,
    String orderBy = 'desc',
    String orderValue = 'amount',
    int index = 0,
    int limit = 10,
    bool cacheable = true,
    bool forceRefresh = false,
  }) async {
    try {
      final _query = <String, dynamic>{
        'merchantCode': merchantCode,
        'orderBy': orderBy,
        'orderValue': orderValue,
        'index': index,
        'limit': limit,
      };
      final _result =
          await ApiClient().getResult<CustomerDataCustomerListDataEntity>(
        path: CustomerDataApiKeys.getMerchantCustomerList,
        query: _query,
        options: cacheable
            ? buildCacheOptions(
                const Duration(minutes: 5),
                primaryKey: CustomerDataApiKeys.getMerchantCustomerList,
                subKey: _query.toString(),
                forceRefresh: forceRefresh,
              )
            : null,
      );
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantCustomerListService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取合伙人客户列表
  Future<ApiClientResult<CustomerDataCustomerListDataEntity>?>
      getClerkCustomerListService({
    required String merchantCode,
    String? userId,
    String orderBy = 'desc',
    String orderValue = 'amount',
    int index = 0,
    int limit = 10,
    bool cacheable = true,
    bool forceRefresh = false,
  }) async {
    try {
      final _query = <String, dynamic>{
        'merchantCode': merchantCode,
        'userId': userId,
        'orderBy': orderBy,
        'orderValue': orderValue,
        'index': index,
        'limit': limit,
      };
      final _result =
          await ApiClient().getResult<CustomerDataCustomerListDataEntity>(
        path: CustomerDataApiKeys.getClerkCustomerList,
        query: _query,
        options: cacheable
            ? buildCacheOptions(
                const Duration(minutes: 5),
                primaryKey: CustomerDataApiKeys.getClerkCustomerList,
                subKey: _query.toString(),
                forceRefresh: forceRefresh,
              )
            : null,
      );
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'getClerkCustomerListService',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
