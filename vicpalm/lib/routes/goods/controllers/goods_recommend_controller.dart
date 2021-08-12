import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/services/goods_recommend_service.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';

/// 控制器
class GoodsRecommendController extends GetxController
    with GoodsRecommendService {
  /// 初始化
  GoodsRecommendController();

  /// 初始化
  @override
  void onInit() async {
    super.onInit();
    //初始化tagTree
    await getEventTypes();
  }

  /// 翻页控制器
  final easyRefreshController = EasyRefreshController();

  /// 标签数组
  final tabList = <String>[].obs;

  /// 标签索引
  final _tabIndex = 0.obs;

  /// 标签索引
  int get tabIndex => _tabIndex.value;

  /// 标签索引
  set tabIndex(int value) {
    _tabIndex(value);
    pageIndex = 1;
    getGoodsList();
  }

  /// 页码
  int pageIndex = 1;

  /// 排序
  final _sortIndex = 0.obs;

  /// 排序
  int get sortIndex => _sortIndex.value;

  /// 排序
  set sortIndex(int value) {
    _sortIndex(value);
    pageIndex = 1;
    getGoodsList();
  }

  /// 商品列表
  final dataList = <String>[].obs;

  /// 获取标签数据
  Future<void> getGoodsClassList() async {
    Future.delayed(const Duration(seconds: 1), () {});
  }

  /// 获取商品数据
  Future<void> getGoodsList() async {
    if (pageIndex == 1) {
      dataList.clear();
    }

    Future.delayed(const Duration(seconds: 1), () {});
  }
}
