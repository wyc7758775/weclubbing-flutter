import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/browse_records_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';

/// 控制器
class BrowseRecordsController extends GetxController with UserService {
  /// 构造
  BrowseRecordsController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    //初始化标签树
    // initTagTree();
    initTagTree();
    //初始化列表
    getBrowseRecord('all', '1');
  }

  /// tab索引
  final _tabIndex = 0.obs;

  /// tab索引
  int get tabIndex => _tabIndex.value;

  /// tab索引
  set tabIndex(int value) {
    _tabIndex(value);
  }

  ///tabList
  final _tabList = <String>[].obs;

  ///
  List<String> get tabList => _tabList;

  ///
  set tabList(List<String> value) {
    _tabList(value);
  }

  ///浏览记录数据
  final _dataList = <BrowseRecordsResponseList>[].obs;

  ///浏览记录数据
  List<BrowseRecordsResponseList> get dataList => _dataList;

  ///浏览记录数据
  set dataList(List<BrowseRecordsResponseList> value) {
    _dataList(value);
  }

  ///初始化标签树
  Future<void> initTagTree() async {
    final _tagTreeEntity = await getTag('productBrowsingHistory');
    final list = _tagTreeEntity.subs;
    final tagList = ['全部'];
    for (final TagTreeSubs in list) {
      if (TagTreeSubs.code != "official") {
        tagList.add(TagTreeSubs.name);
      }
    }
    _tabList(tagList);
  }

  ///获取全部收藏
  Future<void> getBrowseRecord(String catalog, String pageIndex) async {
    getUserBrowseRecord(catalog, pageIndex).then((value) {
      _dataList.addAll(value.xList);
    });
  }
}
