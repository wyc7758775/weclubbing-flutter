import 'dart:io';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_square_repository_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/services/goods_suorce_square_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';

/// 控制器
class GoodsSourceSquareController extends GetxController
    with UserService, GoodsSourceSquareService {
  /// 初始化
  GoodsSourceSquareController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 刷新控制器
  EasyRefreshController easyRefreshController = EasyRefreshController();

  /// tab数据
  final _tabList = <TagTreeSubs>[].obs;

  /// tab数据
  List<TagTreeSubs> get tabList => _tabList;

  /// tab数据
  set tabList(List<TagTreeSubs> value) {
    _tabList(value);
  }

  /// 货源列表数据
  final _dataList = <GoodsSourceSquareRepositoryDataList>[].obs;

  /// 货源列表数据
  List<GoodsSourceSquareRepositoryDataList> get dataList => _dataList;

  /// 货源列表数据
  set dataList(List<GoodsSourceSquareRepositoryDataList> value) {
    _dataList(value);
  }

  /// tab索引
  final _tabIndex = 0.obs;

  /// tab索引
  int get tabIndex => _tabIndex.value;

  /// tab索引
  set tabIndex(int value) {
    _tabIndex(value);
    pageIndex = 1;
    getData();
  }

  /// 排序索引
  final _sortIndex = 0.obs;

  /// 排序索引
  int get sortIndex => _sortIndex.value;

  /// 排序索引
  set sortIndex(int value) {
    _sortIndex(value);
  }

  /// 搜索关键词
  final _keyword = ''.obs;

  /// 搜索关键词
  String get keyword => _keyword.value;

  /// 搜索关键词
  set keyword(String value) {
    _keyword(value);
  }

  /// 页码
  int pageIndex = 1;

  /// 获取tab数据
  Future<void> getTabData() async {
    await Future<dynamic>.delayed(
      const Duration(seconds: 1),
    );
    _tabList.clear();
    final tagTree = await getTag('productMerchant');
    _tabList(tagTree.subs);
    final all = TagTreeSubs();
    all.name = '全部';
    all.code = 'all';
    _tabList.insert(0, all);
  }

  /// 获取商品数据
  Future<void> getData() async {
    if (pageIndex == 1) {
      _dataList.clear();
    }

    ///获取分类
    String tagCodes = '';
    if (tabList.isNotEmpty) {
      if (tabList[tabIndex].code == 'all') {
        tagCodes = '';
      } else {
        tagCodes = "['${tabList[tabIndex].code}']";
      }
    }

    late GoodsSourceSquareData goodsSourceSquareData;
    // 苹果不展示虚拟商品
    if (Platform.isIOS) {
      goodsSourceSquareData = await getGoodsSpecList(
        tagCodes: tagCodes,
        keyword: keyword,
        pageIndex: pageIndex.toString(),
        statuses: '[1]', //状态
        excludedTypeCodes: "['virtual']",
        hidden: '0',
        sortType: sortIndex == 0 ? 'time' : 'hot',
      );
    } else if (Platform.isAndroid) {
      goodsSourceSquareData = await getGoodsSpecList(
        tagCodes: tagCodes,
        keyword: keyword,
        pageIndex: pageIndex.toString(),
        statuses: '[1]', //状态
        sortType: sortIndex == 0 ? 'time' : 'hot',
      );
    }
    _dataList.addAll(goodsSourceSquareData.xList ?? []);
    if (goodsSourceSquareData.count == _dataList.length) {
      easyRefreshController.finishLoad(noMore: true);
    }
  }
}
