import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/search/get_clerk_merchant_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/search_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class AssociateSearchController extends GetxController
    with SearchService, UserService {
  /// 初始化
  AssociateSearchController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 刷新控制器
  final refreshController = DSListController<GetClerkMerchantDataList>();

  /// 初始化控制器
  Future<void> init() async {}

  /// 搜索内容
  final _keyword = "".obs;

  /// 获取搜索内容
  String get keyword => _keyword.value;

  /// 设置搜索内容
  set keyword(String value) {
    _keyword(value);
  }

  /// 获取名片列表
  Future<DSListRequestNetworkResult<GetClerkMerchantDataList>>
      getClerkMerchantResult(
    int page,
  ) async {
    if ((_userController.userId ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return DSListRequestNetworkResult(
        noMore: true,
        data: [],
      );
    }

    const int limit = 20;

    final result = await getClerkMerchant(
      userId: _userController.userId!,
      index: page,
      limit: limit,
      searchValue: keyword,
      showLoading: false,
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

  ///
  Future<bool> delMerchantClerkResult({
    required String merchantCodes,
  }) async {
    if ((userInfo.id ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return false;
    }

    List<String> item = [];

    item.add(merchantCodes);

    final result = await delMerchantClerk(
      userId: userInfo.id!,
      merchantCodes: json.encode(item),
      showLoading: true,
    );

    return result;
  }

  ///
  Future<bool> addMerchantClerkResult({
    required String merchantCodes,
  }) async {
    if ((userInfo.id ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return false;
    }

    List<String> item = [];

    item.add(merchantCodes);

    final result = await addMerchantClerk(
      userId: userInfo.id!,
      merchantCodes: json.encode(item),
      type: 'common',
      showLoading: true,
    );

    return result;
  }
}
