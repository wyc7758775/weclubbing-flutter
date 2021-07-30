import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 控制器
class UserCollectionController extends GetxController {
  /// 构造
  UserCollectionController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();

    initTempData();
  }

  /// typeIndex
  final _typeIndex = 0.obs;

  /// typeIndex
  int get typeIndex => _typeIndex.value;

  /// typeIndex
  set typeIndex(int value) {
    _typeIndex(value);
  }

  ///
  final _dataList = <String>[].obs;

  ///
  List<String> get dataList => _dataList;

  ///
  set dataList(List<String> value) {
    _dataList(value);
  }

  /// 是否管理
  final _isManager = false.obs;

  /// 是否管理
  bool get isManager => _isManager.value;

  /// 是否管理
  set isManager(bool value) {
    _isManager(value);
  }

  ///

  void initTempData() {
    for (int i = 0; i < 20; i++) {
      _dataList.add(i.toString());
    }
  }
}
