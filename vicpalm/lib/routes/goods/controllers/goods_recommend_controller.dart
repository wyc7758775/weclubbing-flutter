import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_recommend_entity.dart';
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
  }

  /// 翻页控制器
  final easyRefreshController = EasyRefreshController();

  /// 标签数组
  final _tabList = <EventTypesTypeList>[].obs;

  ///
  List<EventTypesTypeList> get tabList => _tabList;

  ///
  set tabList(List<EventTypesTypeList> val) {
    _tabList(val);
  }

  /// 关键字
  final keyWord = "".obs;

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
  final dataList = <GoodsRecommendList>[].obs;

  /// 获取标签数据
  Future<void> getGoodsClassList() async {
    //初始化tagTree
    final _eventTypesEntity = await getEventTypes();
    final all = EventTypesTypeList();
    all.code = null;
    all.name = '全部';
    all.count = _eventTypesEntity.allCount;
    _eventTypesEntity.typeList?.insert(0, all);
    if (_eventTypesEntity.otherCount! > 0) {
      final other = EventTypesTypeList();
      other.code = '0';
      other.name = '其他';
      other.count = _eventTypesEntity.otherCount;
      _eventTypesEntity.typeList?.add(other);
    }
    _tabList(_eventTypesEntity.typeList);
    getGoodsList();
  }

  /// 获取商品数据
  Future<void> getGoodsList() async {
    if (pageIndex == 1) {
      dataList.clear();
    }

    final data = await getRecommendedEvent(
      sortIndex: sortIndex,
      keyword: keyWord.value,
      tabListCode: tabList[tabIndex].code,
      pageIndex: pageIndex.toString(),
      pageLimit: '10',
    );

    dataList.addAll(data.xList);
    if (dataList.length == data.count) {
      easyRefreshController.finishLoad(noMore: true);
    }
  }
}
