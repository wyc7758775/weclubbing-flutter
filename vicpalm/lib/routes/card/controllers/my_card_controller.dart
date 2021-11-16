import 'dart:math';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_live_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class MyCardController extends GetxController with CardService, UserService {
  /// 初始化
  MyCardController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    Future.delayed(Duration.zero, () {
      getClerkTagCodeLists();
    });
  }

  /// 刷新控制器
  EasyRefreshController easyRefreshController = EasyRefreshController();

  /// 名片列表DSList控制器
  final getMyCardDsListController = DSListController<CardInfoResponseData>();

  /// **********
  /// 列表
  /// **********

  /// 名片列表
  final _cardDataList = <CardInfoResponseData>[].obs;

  /// 获取名片列表
  List<CardInfoResponseData> get cardDataList => _cardDataList;

  /// 设置名片列表
  set cardDataList(List<CardInfoResponseData> value) {
    _cardDataList(value);
  }

  /// 名片直播列表
  final _cardLiveList = <GetCardLiveResponseData>[].obs;

  /// 外界获取名片直播列表
  List<GetCardLiveResponseData> get cardLiveList => _cardLiveList;

  /// 外界设置名片直播列表
  set cardLiveList(List<GetCardLiveResponseData> value) {
    _cardLiveList(value);
  }

  /// 页码
  int pageIndex = 1;

  /// **********
  /// 筛选
  /// **********

  /// 前两栏筛选列表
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
        {"value": "全部分类", "params": ""},
      ],
      "index": 0
    },
    {
      "dataList": [
        {"value": "筛选", "params": "0"},
      ],
      "index": 0,
    }
  ].obs;

  /// 第三栏筛选列表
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

  /// 现在的筛选下标
  final _currentFilterIndex = 0.obs;

  /// 外部获取筛选下标
  int get currentFilterIndex => _currentFilterIndex.value;

  /// 外部设置筛选下标
  set currentFilterIndex(int value) {
    _currentFilterIndex(value);
  }

  /// 修改数组下标
  /// * [index] 第一项下标
  /// * [sort] 第二项下标
  void changeFilterTitle(int index, int sort) {
    /// 点击的下标为2时使用其他方法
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
  void jumpOperatingPoint({CardInfoResponseData? item}) {
    bool isPassInMerchant() {
      if (item?.merchantCode != "temporary" && item?.status == 2) {
        DSToast.show(text: "待审核中不能进入");
        return true;
      }
      return false;
    }

    /// router
    if (isPassInMerchant()) {
      return;
    }
    final mainMerchantCode = item?.merchantType == 'mainStore'
        ? item?.merchantCode
        : item?.mainMerchantCode;

    Get.toNamed<dynamic>(CardPageKeys.operatingPoint);
  }

  /// 跳转到名片详情
  /// * [item] as [CardInfoResponseData] 名片的详情
  /// * [type] as [CardJumpType] 名片的跳转类型
  void jumpCardDetails({
    CardInfoResponseData? item,
    CardJumpType type = CardJumpType.card,
  }) {
    // switch (item?.styleType) {
    //   case "business":
    //     Get.toNamed<dynamic>(
    //       CardPageKeys.business,
    //       arguments: {"type": type, "params": item},
    //     );
    //     break;
    //   case "festival":
    //     Get.toNamed<dynamic>(
    //       CardPageKeys.festival,
    //       arguments: {"type": type, "params": item},
    //     );
    //     break;
    //   case "video":
    //     Get.toNamed<dynamic>(
    //       CardPageKeys.video,
    //       arguments: {"type": type, "params": item},
    //     );
    //     break;
    //   case "placard":
    //     Get.toNamed<dynamic>(
    //       CardPageKeys.placard,
    //       arguments: {"type": type, "params": item},
    //     );
    //     break;
    //   default:
    // }

    Get.toNamed<dynamic>(
      CardPageKeys.cardDetails,
      arguments: {
        "type": type,
        "params": item,
      },
    )!
        .then((dynamic value) async {
      getMyCards();
    });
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

  /// 获取名片列表
  Future<void> getMyCards() async {
    const int limit = 20;
    final int skip = (pageIndex - 1) * limit;

    if (pageIndex == 1) {
      easyRefreshController.finishLoad(noMore: false);
      getCardLives();
    }

    /// 排序（time按时间排序，hot按热度排序，attention按常用频率排序
    final String orderBy = handleExtractParameters(
      list: filterList,
      index: 0,
    );

    /// 行业分类
    final String tagCode = handleExtractParameters(
      list: filterList,
      index: 1,
    );

    /// 名片模板
    final String styleType = handleExtractParameters(
      list: filterLists,
      index: 0,
    );

    /// 名片角色
    final String role = handleExtractParameters(
      list: filterLists,
      index: 1,
    );

    /// 商家级别,merchant为基础，channel为品牌，ultimate为旗舰
    final String level = handleExtractParameters(
      list: filterLists,
      index: 2,
    );

    final result = await getMyCardList(
      tagCode: tagCode,
      orderBy: orderBy,
      styleType: styleType,
      role: role,
      skip: skip.toString(),
      limit: limit.toString(),
      level: level,
      loading: false,
    );
    if (result != null) {
      if (pageIndex == 1) {
        _cardDataList.clear();
      }
      _cardDataList.addAll(result);
      if (result.isEmpty) {
        easyRefreshController.finishLoad(noMore: true);
      }
    }

    // await getMyCardsByFilter(
    //   tagCode: "",
    //   orderBy: orderBy,
    //   styleType: styleType,
    //   role: role,
    //   skip: skip.toString(),
    //   limit: limit.toString(),
    //   level: level,
    // ).then((value) {
    //   if (pageIndex == 1) {
    //     _cardDataList.clear();
    //   }
    //   _cardDataList.addAll(value);
    //   if (value.isEmpty) {
    //     easyRefreshController.finishLoad(noMore: true);
    //   }
    // });
  }

  /// 获取名片列表
  Future<DSListRequestNetworkResult<CardInfoResponseData>> getMyCardNew(
    int page,
  ) async {
    const int limit = 20;
    final int skip = (page - 1) * limit;

    if (page == 1) {
      getCardLives();
    }

    /// 排序（time按时间排序，hot按热度排序，attention按常用频率排序
    final String orderBy = handleExtractParameters(
      list: filterList,
      index: 0,
    );

    /// 行业分类
    final String tagCode = handleExtractParameters(
      list: filterList,
      index: 1,
    );

    /// 名片模板
    final String styleType = handleExtractParameters(
      list: filterLists,
      index: 0,
    );

    /// 名片角色
    final String role = handleExtractParameters(
      list: filterLists,
      index: 1,
    );

    /// 商家级别,merchant为基础，channel为品牌，ultimate为旗舰
    final String level = handleExtractParameters(
      list: filterLists,
      index: 2,
    );

    final result = await getMyCardList(
      tagCode: tagCode,
      orderBy: orderBy,
      styleType: styleType,
      role: role,
      skip: skip.toString(),
      limit: limit.toString(),
      level: level,
      loading: false,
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

  /// 获取名片直播列表
  Future<void> getCardLives() async {
    if (userInfo.id == null) {
      DSToast.show(text: "用户id为空!");
      return;
    }

    getCardLive(
      userId: userInfo.id!,
      loading: false,
    ).then((value) {
      if (value != null) {
        if (pageIndex == 1) {
          _cardLiveList.clear();
        }

        _cardLiveList.addAll(value);
      }
    });
  }

  /// 获取我的名片的行业分类
  Future<void> getClerkTagCodeLists() async {
    if (userInfo.id == null) {
      DSToast.show(text: "用户id为空!");
      return;
    }

    getClerkTagCodeList(
      userId: userInfo.id!,
      loading: false,
    ).then((value) {
      if (value != null) {
        final temp = <Map<String, String>>[];
        value.asMap().keys.map((index) {
          temp.add({
            "value": value[index].name ?? "",
            "params": value[index].code ?? "",
          });
        }).toList();

        temp.insert(0, filterList[1]['dataList']![0]! as Map<String, String>);

        filterList[1]['dataList'] = temp;

        filterList.assignAll(filterList.toList());
      }
    });
  }
}
