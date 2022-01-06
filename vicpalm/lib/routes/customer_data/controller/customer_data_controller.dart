import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_agent_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_customer_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_statistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_statistics_of_line_chart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/pages/customer_data_page.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/pages/member_manager_list_page.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/services/customer_data_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class CustomerDataController extends GetxController with CustomerDataService {
  /// 用户控制器
  final userController = Get.find<UserController>();

  /// 页面传参
  CustomerDataPageProps customerDataPageProps =
      Get.arguments as CustomerDataPageProps;

  /// 是否商家，否则合伙人
  bool get isMerchantOrClerk => customerDataPageProps.isMerchantOrClerk;

  /// 客户统计数据
  CustomerDataStatisticsEntity get customerDataStatistics =>
      _customerDataStatistics.value;
  final _customerDataStatistics = CustomerDataStatisticsEntity().obs;

  /// 客户统计数据柱状图
  CustomerDataStatisticsOfLineChartEntity
      get customerDataStatisticsOfLineChart =>
          _customerDataStatisticsOfLineChart.value;
  final _customerDataStatisticsOfLineChart =
      CustomerDataStatisticsOfLineChartEntity().obs;

  /// 合伙人概况（<=2）
  List<CustomerDataCustomerListItem> get clerkListSlice => _clerkListSlice;
  final _clerkListSlice = <CustomerDataCustomerListItem>[].obs;

  /// 代理商概况（<=2）
  List<CustomerDataAgentListItem> get agentListSlice => _agentListSlice;
  final _agentListSlice = <CustomerDataAgentListItem>[].obs;

  /// 客户概况（<=2）
  List<CustomerDataCustomerListItem> get customerListSlice =>
      _customerListSlice;
  final _customerListSlice = <CustomerDataCustomerListItem>[].obs;

  /// 获取客户数据
  Future<DSLoaderEvent> requestCustomerData({
    bool forceRefresh = false,
  }) async {
    final _merchantCode = customerDataPageProps.merchantCode;
    final _userId = customerDataPageProps.userId;
    final _result = await Future.wait([
      // 统计
      getCustomerDataStatisticsService(
        merchantCode: _merchantCode,
        userId: !isMerchantOrClerk ? _userId : null,
        forceRefresh: forceRefresh,
      ),
      // 统计柱状图
      getCustomerDataStatisticsOfLineChartService(
        merchantCode: _merchantCode,
        userId: !isMerchantOrClerk ? _userId : null,
        forceRefresh: forceRefresh,
      ),
      if (isMerchantOrClerk)
        // 商家客户
        getMerchantCustomerListService(
          merchantCode: _merchantCode,
          limit: 2,
          forceRefresh: forceRefresh,
        )
      else
        // 合伙人客户
        getClerkCustomerListService(
          merchantCode: _merchantCode,
          userId: _userId,
          limit: 2,
          forceRefresh: forceRefresh,
        ),
    ]);
    final _customerDataStatisticsResult =
        _result[0] as ApiClientResult<CustomerDataStatisticsEntity>?;
    if (_customerDataStatisticsResult != null &&
        _customerDataStatisticsResult.isDataValid) {
      _customerDataStatistics(_customerDataStatisticsResult.data);
    }
    final _customerDataStatisticsOfLineChartResult =
        _result[1] as ApiClientResult<CustomerDataStatisticsOfLineChartEntity>?;
    if (_customerDataStatisticsOfLineChartResult != null &&
        _customerDataStatisticsOfLineChartResult.isDataValid) {
      _customerDataStatisticsOfLineChart(
          _customerDataStatisticsOfLineChartResult.data);
    }
    final _customerDataMerchantCustomerListSliceResult =
        _result[2] as ApiClientResult<CustomerDataCustomerListDataEntity>?;
    if (_customerDataMerchantCustomerListSliceResult != null &&
        _customerDataMerchantCustomerListSliceResult.isDataValid &&
        _customerDataMerchantCustomerListSliceResult.data!.xList != null) {
      _customerListSlice(
          _customerDataMerchantCustomerListSliceResult.data!.xList);
    }
    return const DSLoaderEvent.done();
  }

  /// 获取人员管理数据
  Future<DSLoaderEvent> requestMemberManagerData({
    bool forceRefresh = false,
  }) async {
    final _merchantCode = customerDataPageProps.merchantCode;
    final _result = await Future.wait([
      if (isMerchantOrClerk) ...[
        // 商家合伙人
        getMerchantClerkListService(
          merchantCode: _merchantCode,
          limit: 2,
          forceRefresh: forceRefresh,
        ),
        // 商家代理商
        getMerchantAgentListService(
          merchantCode: _merchantCode,
          limit: 2,
          forceRefresh: forceRefresh,
        ),
        // 商家客户
        getMerchantCustomerListService(
          merchantCode: _merchantCode,
          limit: 2,
          forceRefresh: forceRefresh,
        ),
      ] else
        // 合伙人客户
        getClerkCustomerListService(
          merchantCode: _merchantCode,
          userId: customerDataPageProps.userId,
          limit: 2,
          forceRefresh: forceRefresh,
        ),
    ]);
    if (isMerchantOrClerk) {
      final _clerkListSliceResult =
          _result[0] as ApiClientResult<CustomerDataCustomerListDataEntity>?;
      if (_clerkListSliceResult != null && _clerkListSliceResult.isDataValid) {
        _clerkListSlice(_clerkListSliceResult.data!.xList);
      }
      final _agentListSliceResult =
          _result[1] as ApiClientResult<CustomerDataAgentListDataEntity>?;
      if (_agentListSliceResult != null && _agentListSliceResult.isDataValid) {
        _agentListSlice(_agentListSliceResult.data!.xList);
      }
      final _customerListSliceResult =
          _result[2] as ApiClientResult<CustomerDataCustomerListDataEntity>?;
      if (_customerListSliceResult != null &&
          _customerListSliceResult.isDataValid) {
        _customerListSlice(_customerListSliceResult.data!.xList);
      }
    } else {
      final _customerListSliceResult =
          _result[0] as ApiClientResult<CustomerDataCustomerListDataEntity>?;
      if (_customerListSliceResult != null &&
          _customerListSliceResult.isDataValid) {
        _customerListSlice(_customerListSliceResult.data!.xList);
      }
    }
    return const DSLoaderEvent.done();
  }

  /// 获取合伙人或客户列表
  Future<DSListRequestNetworkResult<CustomerDataCustomerListItem>>
      getClerkOrCustomerList(
          int index, CustomerDataMemberManagerListPageType type) async {
    final _merchantCode = customerDataPageProps.merchantCode;
    final _userId = customerDataPageProps.userId;
    ApiClientResult<CustomerDataCustomerListDataEntity>? _result;
    if (type == CustomerDataMemberManagerListPageType.clerk) {
      _result = await getMerchantClerkListService(
        merchantCode: _merchantCode,
        index: index,
        limit: 20,
        forceRefresh: true,
      );
    } else if (type == CustomerDataMemberManagerListPageType.customer) {
      if (isMerchantOrClerk) {
        _result = await getMerchantCustomerListService(
          merchantCode: _merchantCode,
          index: index,
          limit: 20,
          forceRefresh: true,
        );
      } else {
        _result = await getClerkCustomerListService(
          merchantCode: _merchantCode,
          userId: _userId,
          limit: 2,
          forceRefresh: true,
        );
      }
    }
    return DSListRequestNetworkResult<CustomerDataCustomerListItem>(
      success: true,
      noMore: _result == null ||
          _result.data == null ||
          _result.data!.xList == null ||
          _result.data!.xList!.isEmpty,
      data: _result?.data?.xList ?? [],
    );
  }

  /// 获取合伙人或客户列表
  Future<DSListRequestNetworkResult<CustomerDataAgentListItem>> getAgentList(
      int index) async {
    final _merchantCode = customerDataPageProps.merchantCode;
    final _result = await getMerchantAgentListService(
      merchantCode: _merchantCode,
      index: index,
      limit: 20,
      forceRefresh: true,
    );
    return DSListRequestNetworkResult<CustomerDataAgentListItem>(
      success: true,
      noMore: _result == null ||
          _result.data == null ||
          _result.data!.xList == null ||
          _result.data!.xList!.isEmpty,
      data: _result?.data?.xList ?? [],
    );
  }
}
