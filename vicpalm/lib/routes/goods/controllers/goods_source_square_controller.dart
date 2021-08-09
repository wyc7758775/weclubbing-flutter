import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';

/// 控制器
class GoodsSourceSquareController extends GetxController {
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
  final _tabList = <String>[].obs;

  /// tab数据
  List<String> get tabList => _tabList;

  /// tab数据
  set tabList(List<String> value) {
    _tabList(value);
  }

  /// 商品列表
  final _dataList = <String>[].obs;

  /// 商品列表
  List<String> get dataList => _dataList;

  /// 商品列表
  set dataList(List<String> value) {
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

  /// 页码
  int pageIndex = 1;

  /// 获取tab数据
  Future<void> getTabData() async {
    await Future<dynamic>.delayed(
      const Duration(seconds: 1),
    );
    _tabList.clear();
    for (int i = 0; i < 10; i++) {
      _tabList.add("tab$i");
    }
  }

  /// 获取商品数据
  Future<void> getData() async {
    if (pageIndex == 1) {
      _dataList.clear();
    }

    Future<dynamic>.delayed(const Duration(seconds: 1), () {
      for (int i = 0; i < 15; i++) {
        _dataList.add(i.toString());
      }
    });
  }
}
