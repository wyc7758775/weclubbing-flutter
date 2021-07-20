import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 控制器
class AddressBookController extends GetxController {
  /// 初始化
  AddressBookController();

  /// 现在的下标
  final _currentFilterIndex = 0.obs;

  /// 外部获取下标
  int get currentFilterIndex => _currentFilterIndex.value;

  /// 外部设置下标
  set currentFilterIndex(int value) {
    _currentFilterIndex(value);
  }

  /// 排序
  List filterList = <dynamic>[
    {
      "dataList": [
        {"value": "名称排序", "params": "up"},
        {"value": "名称排序", "params": "down"}
      ],
      "index": 0
    },
    {
      "dataList": [
        {"value": "收藏时间", "params": "up"},
        {"value": "收藏时间", "params": "down"}
      ],
      "index": 0
    }
  ].obs;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 处理筛选条件
  void handleFilterListIndex(int current, int sort) {
    filterList[current]["index"] = sort;
    filterList.assignAll(filterList.toList()); // 不添加这句数组不刷新
  }
}
