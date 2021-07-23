import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/repositories/my_card_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class MyCardController extends GetxController with CardService {
  /// 初始化
  MyCardController();

  final _myCardRepository = MyCardRepository();

  /// 筛选栏的高度
  final _dropDownMenuTop = 0.0.obs;

  /// 外部获取筛选栏的高度
  double get dropDownMenuTop => _dropDownMenuTop.value;

  /// 设置筛选栏的高度
  set dropDownMenuTop(double value) {
    _dropDownMenuTop(value);
  }

  ///
  List filterList = <dynamic>[
    {
      "dataList": [
        {"value": "综合排序", "params": "attention"},
        {"value": "最新排序", "params": "time"},
        {"value": "热门排序", "params": "hot"},
      ],
      "index": 0
    },
    {
      "dataList": [
        {"value": "全部分类", "params": "0"},
        {"value": "软件", "params": "1"},
        {"value": "商品超市", "params": "2"},
        {"value": "一手房", "params": "3"},
        {"value": "美容美发", "params": "4"},
      ],
      "index": 1
    },
    {
      "dataList": [
        {"value": "筛选", "params": "0"},
      ],
      "index": 0,
    }
  ].obs;

  ///
  final filterLists = <dynamic>[
    {
      "title": "名片",
      "dataList": [
        {"value": "商务名片", "params": "business"},
        {"value": "贺卡名片", "params": "festival"},
        {"value": "视频名片", "params": "video"},
        {"value": "海报名片", "params": "placard"},
      ],
      "index": -1
    },
    {
      "title": "身份",
      "dataList": [
        {"value": "管理员", "params": "0"},
        {"value": "事业合伙人", "params": "1"},
        {"value": "共享合伙人", "params": "2"},
      ],
      "index": -1
    },
    {
      "title": "等级",
      "dataList": [
        {"value": "企业商家", "params": "merchant"},
        {"value": "品牌商家", "params": "channel"},
        {"value": "品牌旗舰", "params": "ultimate"},
        {"value": "旗舰智控", "params": "branchStore"},
      ],
      "index": -1
    }
  ].obs;

  /// 是否显示筛选菜单
  final _isShow = false.obs;

  /// 外部获取是否筛选菜单
  bool get isShow => _isShow.value;

  /// 外部设置是否显示筛选菜单
  set isShow(bool value) {
    _isShow(value);
  }

  /// 是否显示遮罩
  final _isMask = false.obs;

  ///
  bool get isMask => _isMask.value;

  ///
  set isMask(bool value) {
    _isMask(!isMask);
  }

  /// 现在的筛选下标
  final _currentFilterIndex = 0.obs;

  /// 外部获取筛选下标
  int get currentFilterIndex => _currentFilterIndex.value;

  /// 外部设置筛选下标
  set currentFilterIndex(int value) {
    _currentFilterIndex(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 显示遮罩
  void show({int? index}) {
    _isShow(true);
    currentFilterIndex = index ?? 0;
  }

  /// 隐藏遮罩
  void hide() {
    _isShow(false);
  }

  /// 获取筛选栏高度
  void getFilterBarHeight({required GlobalKey key}) {
    final RenderBox dropDownItemRenderBox =
        key.currentContext!.findRenderObject() as RenderBox;

    final size = dropDownItemRenderBox.size;

    _dropDownMenuTop(size.height);
  }

  /// 处理是否显示筛选菜单
  void handleIsShow({required int index}) {
    if (currentFilterIndex == index) {
      if (isShow) {
        hide();
      } else {
        show();
      }
    } else {
      if (isShow) {
        hide();
      }
      show();
    }
  }

  /// 修改数组下标
  void changeFilterTitle(int index, int sort) {
    if (currentFilterIndex == 2) {
      filterLists[index]["index"] = sort;
      filterLists.assignAll(filterLists.toList());
    } else {
      filterList[index]["index"] = sort;
    }
  }

  /// 处理重置
  void handleReset() {
    for (int i = 0; i < filterLists.length; i++) {
      filterLists[i]["index"] = -1;
      filterLists.assignAll(filterLists.toList());
    }
  }

  /// 跳转到数据分析
  void jumpDataAnalysis() {
    Get.toNamed<dynamic>(CardPageKeys.dataAnalysis);
  }

  /// 跳转到经营点
  void jumpOperatingPoint() {
    Get.toNamed<dynamic>(CardPageKeys.operatingPoint);
  }

  /// 跳转到名片详情
  void jumpCardDetails() {
    // Get.toNamed<dynamic>(CardPageKeys.cardDetails);
    Get.toNamed<dynamic>(CardPageKeys.festival);
  }

  /// 获取名片列表
  Future<DSListRequestNetworkResult<GetMyCardResponseData>> getMyCards(
      int index) async {
    const int limit = 20;
    final int skip = (index - 1) * limit;

    try {
      final result = await getMyCardsByFilter(
          skip: skip.toString(), limit: limit.toString());
      return DSListRequestNetworkResult<GetMyCardResponseData>(data: result);
    } catch (error, stackTrace) {
      Logger().debug(
        'getMyCards',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return DSListRequestNetworkResult<GetMyCardResponseData>(
      noMore: true,
    );
  }
}
