import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 控制器
class HomeTabFirstController extends GetxController {
  /// 构造
  HomeTabFirstController();

  ///
  ScrollController? scrollController;

  final _tagY = 0.0.obs;

  /// 标签活动下标
  final _currentIndex = 0.obs;

  /// 商品列表分类
  final _classIndex = 0.obs;

  final _goodsList = <String>[].obs;

  final _showTab = false.obs;

  List<String> get goodsList => _goodsList;

  void addGoods(String str){
    _goodsList.add(str);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
    initController();
  }

  void initController(){
    scrollController = ScrollController();
    scrollController!.addListener(() {

      if(scrollController!.position.pixels <= 0){
        tagY = 0;
      }else{
        tagY = scrollController!.position.pixels * -1;
      }

      if(scrollController!.position.pixels >= 446){
        showTab = true;
      }else{
        if(showTab){
          showTab = false;
        }
      }

      print(scrollController!.position.pixels);

    });
  }

  /// 初始化
  Future<void> init() async {}

  /// 设置活动下标
  set currentIndex(int newValue) {
    _currentIndex(newValue);
  }

  /// 获取活动下标
  int get currentIndex => _currentIndex.value;

  int get classIndex => _classIndex.value;

  set classIndex(int value) {
    _classIndex(value);
  }

  bool get showTab => _showTab.value;

  set showTab(bool value) {
    _showTab(value);
  }

  double get tagY => _tagY.value;

  set tagY(double value) {
    _tagY(value);
  }

}
