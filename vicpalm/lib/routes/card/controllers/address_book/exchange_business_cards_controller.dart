import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_apply_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/browsing_records/get_min_brows_load_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/address_book_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class ExchangeBusinessCardsController extends GetxController with AddressBook {
  /// 初始化
  ExchangeBusinessCardsController();

  /// 浏览刷新控制器
  final applyController = DSListController<GetApplyListResponseData>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// create by 韦斌 on 2021/11/11 09:38
  /// 说明: 处理名片交换记录同意按钮
  Future<void> handleExchangeClerks({
    required GetApplyListResponseData item,
  }) async {
    int status = int.parse(item.status ?? "0");

    if (status != 2) {
      return;
    }

    String clerkId = item.toOthersClerkId ?? "";

    String merchantCode = item.toOthersMerchantCode ?? "";

    String applyClerkId = item.clerkId ?? "";

    if ((_userController.userId ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return;
    }

    if (clerkId.isEmpty) {
      DSToast.show(text: "用户clerkId为空");
      return;
    }

    if (merchantCode.isEmpty) {
      DSToast.show(text: "用户merchantCode为空");
      return;
    }

    if (applyClerkId.isEmpty) {
      DSToast.show(text: "用户applyClerkId为空");
      return;
    }

    handleExchangeClerk(
      status: '3',
      clerkId: clerkId,
      merchantCode: merchantCode,
      userId: _userController.userId!,
      applyClerkId: applyClerkId,
    ).then((value) {
      if (value != null) {
        applyController.refresh();
      }
    });
  }

  /// 请求浏览数据
  Future<DSListRequestNetworkResult<GetApplyListResponseData>> getApplyLists(
    int page,
  ) async {
    final result = await getApplyList(
      orderBy: 'desc',
      orderValue: 'time',
      index: page.toString(),
      limit: "20",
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

  @override
  void dispose() {
    super.dispose();
  }
}
