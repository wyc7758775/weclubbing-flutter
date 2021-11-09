import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 控制器
class SearchController extends GetxController {
  /// 初始化
  SearchController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 当前城市
  final _city = "南宁哈哈".obs;

  /// 关键字
  final keyword = "".obs;

  /// 历史记录
  List<String> historyList = <String>[].obs;

  /// 热门列表
  List<String> hotList = <String>[].obs;

  String get city => _city.value;

  set city(String value) {
    _city(value);
  }

  /// 添加历史记录
  void addHistory() {
    if (historyList.contains(keyword.value)) {
      historyList.remove(keyword.value);
    }
    historyList.insert(0, keyword.value);
  }

  /// 保存历史记录
  void saveHistory() {
    MMKVStorage().setString("searchKeywordList", historyList.toString());
  }

  /// 获取历史记录
  void getHistory() {
    final String str = MMKVStorage().getString("searchKeywordList") ?? "";
    if (str.isNotEmpty) {
      historyList = json.decode(str) as List<String>;
    }
  }

  /// 清空历史记录
  void clearHistory() {
    MMKVStorage().removeValue("searchKeywordList");
    historyList.clear();
  }

  /// 搜索
  void search() {
    addHistory();
    Get.toNamed<dynamic>(HomePageKeys.homeSearchPage);
  }
}
