import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/browsing_records/get_clerk_customer_List_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/browsing_records/get_min_brows_load_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/browsing_records_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class BrowsingRecordsController extends GetxController
    with BrowsingRecordsService {
  /// 初始化
  BrowsingRecordsController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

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

  /// 浏览刷新控制器
  final browseController = DSListController<GetMinBrowsLoadResponseData>();

  /// 访客刷新控制器
  final visitorController = DSListController<GetClerkCustomerListDataList>();

  /// 请求浏览数据
  Future<DSListRequestNetworkResult<GetMinBrowsLoadResponseData>>
      getMinBrowsLoads(
    int page,
  ) async {
    final result = await getMinBrowsLoad(
      index: page.toString(),
      limit: '20',
      orderBy: 'desc',
      orderValue: 'time',
    );

    if (result != null) {
      return DSListRequestNetworkResult(
        noMore: result.isEmpty,
        data: result,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }

  /// 请求访客数据
  Future<DSListRequestNetworkResult<GetClerkCustomerListDataList>>
      getClerkCustomerLists(
    int page,
  ) async {
    final userInfo = _userController.userInfo;

    if ((userInfo.merchantCode ?? "").isEmpty) {
      DSToast.show(text: "商家code为空");
      return DSListRequestNetworkResult(
        noMore: true,
        data: [],
      );
    }

    if ((userInfo.id ?? "").isEmpty) {
      DSToast.show(text: "");
      return DSListRequestNetworkResult(
        noMore: true,
        data: [],
      );
    }

    final result = await getClerkCustomerList(
      userId: userInfo.id!,
      merchantCode: userInfo.merchantCode!,
      limit: '20',
      orderValue: 'time',
      index: page.toString(),
      orderBy: 'desc',
    );

    if (result != null) {
      return DSListRequestNetworkResult(
        noMore: (result.xList ?? []).isEmpty,
        data: result.xList,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }
}
