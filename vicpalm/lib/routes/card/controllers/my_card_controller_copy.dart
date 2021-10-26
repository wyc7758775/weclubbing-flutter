// import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
// import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_live_response_entity.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/repositories/my_card_repository.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/services/card_service.dart';
// import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
// import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
// import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter_easyrefresh/easy_refresh.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
//
// /// 控制器
// class MyCardController extends GetxController with CardService {
//   /// 初始化
//   MyCardController();
//
//   final _userController = Get.find<UserController>();
//
//   final _myCardRepository = MyCardRepository();
//
//   /// 名片列表DSList控制器
//   final getMyCardDsListController = DSListController<CardInfoResponseData>();
//
//   final _cardDataList = <CardInfoResponseData>[].obs;
//
//   /// 刷新控制器
//   EasyRefreshController easyRefreshController = EasyRefreshController();
//
//   ///
//   List<CardInfoResponseData> get cardDataList => _cardDataList;
//
//   /// 翻页状态  0,正在加载,1,加载完毕,2,没有数据
//   final _loadingState = 0.obs;
//
//   ///
//   int get loadingState => _loadingState.value;
//
//   ///
//   set loadingState(int value) {
//     _loadingState(value);
//   }
//
//   /// 页码
//   int pageIndex = 1;
//
//   ///
//   List filterList = <dynamic>[
//     {
//       "dataList": [
//         {"value": "综合排序", "params": "attention"},
//         {"value": "最新排序", "params": "time"},
//         {"value": "热门排序", "params": "hot"},
//       ],
//       "index": 0
//     },
//     {
//       "dataList": [
//         {"value": "全部分类", "params": "0"},
//         {"value": "软件", "params": "1"},
//         {"value": "商品超市", "params": "2"},
//         {"value": "一手房", "params": "3"},
//         {"value": "美容美发", "params": "4"},
//       ],
//       "index": 1
//     },
//     {
//       "dataList": [
//         {"value": "筛选", "params": "0"},
//       ],
//       "index": 0,
//     }
//   ].obs;
//
//   ///
//   final filterLists = <dynamic>[
//     {
//       "title": "名片",
//       "dataList": [
//         {"value": "商务名片", "params": "business"},
//         {"value": "贺卡名片", "params": "festival"},
//         {"value": "视频名片", "params": "video"},
//         {"value": "海报名片", "params": "placard"},
//       ],
//       "index": -1
//     },
//     {
//       "title": "身份",
//       "dataList": [
//         {"value": "管理员", "params": "0"},
//         {"value": "事业合伙人", "params": "1"},
//         {"value": "共享合伙人", "params": "2"},
//       ],
//       "index": -1
//     },
//     {
//       "title": "等级",
//       "dataList": [
//         {"value": "企业商家", "params": "merchant"},
//         {"value": "品牌商家", "params": "channel"},
//         {"value": "品牌旗舰", "params": "ultimate"},
//         {"value": "旗舰智控", "params": "branchStore"},
//       ],
//       "index": -1
//     }
//   ].obs;
//
//   /// 是否显示筛选菜单
//   final _isShow = false.obs;
//
//   /// 外部获取是否筛选菜单
//   bool get isShow => _isShow.value;
//
//   /// 外部设置是否显示筛选菜单
//   set isShow(bool value) {
//     _isShow(value);
//   }
//
//   /// 是否显示遮罩
//   final _isMask = false.obs;
//
//   ///
//   bool get isMask => _isMask.value;
//
//   ///
//   set isMask(bool value) {
//     _isMask(!isMask);
//   }
//
//   /// 现在的筛选下标
//   final _currentFilterIndex = 0.obs;
//
//   /// 外部获取筛选下标
//   int get currentFilterIndex => _currentFilterIndex.value;
//
//   /// 外部设置筛选下标
//   set currentFilterIndex(int value) {
//     _currentFilterIndex(value);
//   }
//
//   /// 名片直播列表
//   final _cardLiveList = <GetCardLiveResponseData>[].obs;
//
//   /// 外界获取名片直播列表
//   List<GetCardLiveResponseData> get cardLiveList => _cardLiveList;
//
//   /// 外界设置名片直播列表
//   set cardLiveList(List<GetCardLiveResponseData> value) {
//     _cardLiveList(value);
//   }
//
//   /// 初始化
//   @override
//   void onInit() {
//     super.onInit();
//     init();
//   }
//
//   /// 初始化控制器
//   Future<void> init() async {}
//
//   /// 修改数组下标
//   void changeFilterTitle(int index, int sort) {
//     /// 点击的下标为2时使用其他方法
//     if (currentFilterIndex == 2) {
//       filterLists[index]["index"] = sort;
//       filterLists.assignAll(filterLists.toList());
//     } else {
//       filterList[index]["index"] = sort;
//       handleRefreshList();
//     }
//   }
//
//   /// 处理重置
//   void handleReset() {
//     for (int i = 0; i < filterLists.length; i++) {
//       filterLists[i]["index"] = -1;
//       filterLists.assignAll(filterLists.toList());
//     }
//   }
//
//   /// 刷新列表
//   void handleRefreshList() {
//     getMyCardDsListController.refresh();
//   }
//
//   /// 跳转到数据分析
//   void jumpDataAnalysis() {
//     Get.toNamed<dynamic>(CardPageKeys.dataAnalysis);
//   }
//
//   /// 跳转到经营点
//   void jumpOperatingPoint() {
//     Get.toNamed<dynamic>(CardPageKeys.operatingPoint);
//   }
//
//   /// 跳转到名片详情
//   void jumpCardDetails({
//     CardInfoResponseData? item,
//     CardJumpType type = CardJumpType.card,
//   }) {
//     switch (item?.styleType) {
//       case "business":
//         Get.toNamed<dynamic>(
//           CardPageKeys.business,
//           arguments: {"type": type, "params": item},
//         );
//         break;
//       case "festival":
//         Get.toNamed<dynamic>(
//           CardPageKeys.festival,
//           arguments: {"type": type, "params": item},
//         );
//         break;
//       case "video":
//         Get.toNamed<dynamic>(
//           CardPageKeys.video,
//           arguments: {"type": type, "params": item},
//         );
//         break;
//       case "placard":
//         Get.toNamed<dynamic>(
//           CardPageKeys.placard,
//           arguments: {"type": type, "params": item},
//         );
//         break;
//       default:
//     }
//   }
//
//   /// 提取参数
//   String handleExtractParameters({required List list, required int index}) {
//     return list[index]["index"] == -1
//         ? ""
//         : list[index]["dataList"][list[index]["index"]]["params"].toString();
//   }
//
//   /// 处理名片类型
//   void handleStyleType({required String styleType, Function? fun}) {
//     switch (styleType) {
//       case "business":
//       case "festival":
//       case "video":
//       case "placard":
//       default:
//     }
//   }
//
//   /// 获取名片列表
//   Future<DSListRequestNetworkResult<CardInfoResponseData>> getMyCards(
//     int index,
//   ) async {
//     const int limit = 20;
//     final int skip = (index - 1) * limit;
//
//     if (index == 0) {
//       _cardDataList.clear();
//       _cardLiveList.clear();
//       loadingState = 0;
//       getCardLives();
//     }
//
//     /// 排序（time按时间排序，hot按热度排序，attention按常用频率排序
//     final String orderBy = handleExtractParameters(list: filterList, index: 0);
//
//     /// 名片模板
//     final String styleType =
//         handleExtractParameters(list: filterLists, index: 0);
//
//     /// 名片角色
//     final String role = handleExtractParameters(list: filterLists, index: 1);
//
//     /// 商家级别,merchant为基础，channel为品牌，ultimate为旗舰
//     final String level = handleExtractParameters(list: filterLists, index: 2);
//
//     try {
//       final result = await getMyCardsByFilter(
//         tagCode: "",
//         orderBy: orderBy,
//         styleType: styleType,
//         role: role,
//         skip: index.toString(),
//         limit: limit.toString(),
//         level: level,
//       );
//
//       if (result.isEmpty && index == 1) {
//         loadingState = 2;
//       } else if (result.isEmpty && index > 1) {
//         loadingState = 1;
//       } else {
//         loadingState = 0;
//       }
//
//       _cardDataList.addAll(result);
//
//       return DSListRequestNetworkResult<CardInfoResponseData>(data: result);
//     } catch (error, stackTrace) {
//       Logger().debug(
//         'getMyCards',
//         error: error,
//         stackTrace: stackTrace,
//       );
//     }
//
//     return DSListRequestNetworkResult<CardInfoResponseData>(
//       noMore: true,
//     );
//   }
//
//   /// 获取名片直播列表
//   Future<void> getCardLives() async {
//     if (_userController.userId == null) {
//       return;
//     }
//     try {
//       final result = await getCardLive(userId: _userController.userId!);
//
//       _cardLiveList.addAll(result);
//     } catch (error, stackTrace) {
//       Logger().debug(
//         'getCardLives',
//         error: error,
//         stackTrace: stackTrace,
//       );
//     }
//   }
// }
