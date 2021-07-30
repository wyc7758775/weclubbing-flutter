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

  ///
  final _dataList = <String>[].obs;

  ///
  List<String> get dataList => _dataList;

  ///
  set dataList(List<String> value) {
    _dataList(value);
  }

  ///

  void initTempData() {
    for (int i = 0; i < 20; i++) {
      _dataList.add(i.toString());
    }
  }
}
