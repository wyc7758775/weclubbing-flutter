import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/browsing_records_service.dart';

/// 控制器
class BrowsingRecordsController extends GetxController
    with BrowsingRecordsService {
  /// 初始化
  BrowsingRecordsController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 浏览页数
  int browsePageIndex = 1;

  /// 访客页数
  int visitorPageIndex = 1;

  /// 每页多少条
  String limit = "20";

  /// 初始化控制器
  Future<void> init() async {}

  /// 请求浏览数据
  Future<void> getMinBrowsLoads() async {
    // getMinBrowsLoad();
  }

  /// 请求访客数据
  Future<void> getClerkCustomerLists() async {
    // getClerkCustomerList();
  }
}
