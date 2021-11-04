import 'dart:developer';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_income_count_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_income_page_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/8/24 10:25
/// 说明: 奖励金控制器
class BonusController extends GetxController with PromoteService {
  /// 初始化
  BonusController();

  /// 刷新控制器
  EasyRefreshController easyRefreshController = EasyRefreshController();

  /// 刷新控制器
  DSRefresherController refresherController = DSRefresherController();

  /// 列表刷新控制器
  final listController = DSListController<GetIncomePageResponseData>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    Future.delayed(Duration.zero, () {
      getIncomeCounts();
      // getData(isRefresh: true);
    });
  }

  /// 筛选类型
  final filterList = <dynamic>[
    {
      "dataList": [
        {
          "value": "全部奖励金",
          "params": "",
        },
        {
          "value": "限时奖励金",
          "params": "-1",
        },
        {
          "value": "已获得",
          "params": "1",
        },
        {
          "value": "已过期",
          "params": "0",
        }
      ],
      "index": 0,
      "hint": "选择分润状态"
    },
    {
      "dataList": [
        {
          "value": "开始时间",
          "params": "timeST",
        },
        {
          "value": "获得时间",
          "params": "timeIT",
        },
        {
          "value": "过期时间",
          "params": "timeET",
        },
      ],
      "index": 0,
      "hint": "选择时间类型"
    }
  ];

  /// 起始日期
  final startTime = "".obs;

  /// 结束日期
  final endTime = "".obs;

  /// 下标
  final _currentIndex = 0.obs;

  /// 获取下标
  int get currentIndex => _currentIndex.value;

  /// 设置下标
  set currentIndex(int value) {
    _currentIndex(value);
  }

  /// 收入统计
  final _incomeCount = GetIncomeCountResponseData().obs;

  /// 获取收入统计
  GetIncomeCountResponseData get incomeCount => _incomeCount.value;

  /// 设置收入统计
  set incomeCount(GetIncomeCountResponseData value) {
    _incomeCount(value);
  }

  /// 修改数组下标
  void changeFilterTitle(int index, int sort) async {
    filterList[index]["index"] = sort;
    // await getData(isRefresh: true);
    listController.refresh();
  }

  /// 待收入列表
  final _incomePage = <GetIncomePageResponseData>[].obs;

  /// 获取待收入列表
  List<GetIncomePageResponseData> get incomePage => _incomePage;

  /// 设置待收入列表
  set incomePage(List<GetIncomePageResponseData> value) {
    _incomePage(value);
  }

  /// 页码
  int pageIndex = 1;

  /// 刷新
  Future<bool> refreshs() async {
    await getData(isRefresh: true);
    _incomePage.clear();
    return true;
  }

  /// 处理参数问题
  String handleParams({
    int index = 0,
  }) {
    return filterList[index]["dataList"][filterList[index]["index"]]["params"]
        .toString();
  }

  /// 获取数据
  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      pageIndex = 1;
    } else {
      pageIndex++;
    }

    getIncomePage(
      index: pageIndex,
      status: handleParams(),
      timeType: handleParams(index: 1),
    ).then((value) {
      if (value != null) {
        _incomePage.addAll(value);
      }
    });
  }

  /// 获取数据
  Future<DSListRequestNetworkResult<GetIncomePageResponseData>> getDatas(
    int page,
  ) async {
    final _result = await getIncomePage(
      index: page,
      status: handleParams(),
      timeType: handleParams(index: 1),
    );

    if (_result != null) {
      return DSListRequestNetworkResult(
        noMore: _result.isEmpty,
        data: _result,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }

  /// 收入统计
  Future<void> getIncomeCounts() async {
    try {
      final result = await getIncomeCount(
        startTime: startTime.value,
        endTime: endTime.value,
      );

      _incomeCount(result);
    } catch (error, stackTrace) {
      Logger().debug(
        'getIncomeCounts',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
