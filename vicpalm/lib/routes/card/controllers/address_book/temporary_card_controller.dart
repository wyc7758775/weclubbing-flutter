import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_temporary_clerk_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/address_book_service.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/temporary_card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class TemporaryCardController extends GetxController
    with AddressBook, TemporaryCardService {
  /// 初始化
  TemporaryCardController();

  /// 用户详情
  UserInfoResponseData get userInfo => Get.find<UserController>().userInfo;

  /// 刷新控制器
  EasyRefreshController easyRefreshController = EasyRefreshController();

  /// 列表控制器
  final temporaryClerkController =
      DSListController<GetTemporaryClerkResponseDataList>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// tab下标
  final _tabIndex = 0.obs;

  /// 获取tab下标
  int get tabIndex => _tabIndex.value;

  /// 设置tab下标
  set tabIndex(int value) {
    _tabIndex(value);
  }

  /// 现在的下标
  final _currentFilterIndex = 0.obs;

  /// 外部获取下标
  int get currentFilterIndex => _currentFilterIndex.value;

  /// 外部设置下标
  set currentFilterIndex(int value) {
    _currentFilterIndex(value);
  }

  /// 排序
  List filterList = <dynamic>[
    {
      "dataList": [
        {"value": "名称排序", "params": "name"},
        {"value": "名称排序", "params": "name"}
      ],
      "index": 0
    },
    {
      "dataList": [
        {"value": "收藏时间", "params": "createdTime"},
        {"value": "收藏时间", "params": "createdTime"}
      ],
      "index": 0
    }
  ].obs;

  /// 处理筛选条件
  void handleFilterListIndex(int current, int sort) {
    filterList[current]["index"] = sort;
    filterList.assignAll(filterList.toList()); // 不添加这句数组不刷新
  }

  /// 提取参数
  String handleExtractParameters({
    required List list,
    required int index,
  }) {
    return list[index]["index"] == -1
        ? ""
        : list[index]["dataList"][list[index]["index"]]["params"].toString();
  }

  /// 获取我的名片收藏列表
  Future<DSListRequestNetworkResult<GetTemporaryClerkResponseDataList>>
      getTemporaryClerkLists(int page) async {
    if ((userInfo.id ?? "").isEmpty) {
      DSToast.show(text: "用户id为空");
      return DSListRequestNetworkResult(
        noMore: true,
        data: [],
      );
    }

    final _result = await getTemporaryClerkList(
      userId: userInfo.id!,
      index: page,
      limit: 20,
      orderBy: (filterList[currentFilterIndex]["index"] as int) == 0
          ? "desc"
          : "asc",
      orderValue: handleExtractParameters(
        list: filterList,
        index: currentFilterIndex,
      ),
    );

    if (_result != null) {
      return DSListRequestNetworkResult(
        noMore: (_result.xList ?? []).isEmpty,
        data: _result.xList,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }

  /// 弹窗
  void handleChange(int tempClerkId) {
    showCupertinoModalPopup<dynamic>(
      context: Get.context!,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              onPressed: () async {
                shareTempClerk(tempClerkId);
                Navigator.of(context).pop('cancel');
              },
              child: Text('share'.tr),
            ),
            CupertinoActionSheetAction(
              onPressed: () async {
                deleteTempClerk(tempClerkId);

                Navigator.of(context).pop('cancel');
              },
              child: Text('delete'.tr),
              // isDestructiveAction: true,
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () {
              Navigator.of(context).pop('cancel');
            },
            child: Text('cancel'.tr),
          ),
        );
      },
    );
  }

  ///
  void deleteTempClerk(int tempClerkId) async {
    final ids = <int>[];
    ids.add(tempClerkId);
    try {
      await deleteTemporaryClerk(
        operatorUserId: userInfo.id ?? '',
        ids: json.encode(ids),
        loading: true,
      );
      DSToast.show(text: '删除成功');
    } catch (error) {
      Logger().debug(
        'deleteTempClerk',
        error: error,
      );
    } finally {
      temporaryClerkController.silentRefresh();
    }
  }

  ///
  void shareTempClerk(int tempClerkId) {}
}
