import 'dart:math';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

///购物车控制器
class ShoppingCartController extends GetxController {
  ///构造
  ShoppingCartController();

  ///全选控制titleMap
  final _map = {0: false}.obs;

  final _dataList = <Map<String, Object>>[].obs;

  ///取值
  // ignore: invalid_use_of_protected_member
  Map<int, bool> get map => _map.value;

  ///赋值
  set map(Map<int, bool> map) {
    _map(map);
    // print('diaoyongle');
  }

  ///初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    ///初始化map
    for (int i = 0; i < 5; i++) {
      map[i] = false;
      final List<bool> list = [];
      for (int j = 0; j < Random().nextInt(4); j++) {
        list.add(false);
      }
      final Map<String, Object> temp = {"tag": false, "list": list};
      _dataList.add(temp);
    }
  }

  ///取值
  // ignore: invalid_use_of_protected_member
  List<Map<String, Object>> get dataList => _dataList.value;

  ///赋值
  set dataList(List<Map<String, Object>> value) {
    _dataList(value);
  }

  ///全选，反选
  // ignore: avoid_positional_boolean_parameters
  void changeAll(bool value) {
    for (int i = 0; i < _dataList.length; i++) {
      final Map<String, Object> temp = _dataList[i];
      temp["tag"] = value;
      final List<bool> list = temp["list"]! as List<bool>;
      for (int j = 0; j < list.length; j++) {
        list[j] = value;
      }
      temp["list"] = list;

      _dataList[i] = temp;
    }
    // _dataList(temp);
  }

  ///获取全部状态
  bool getAllState() {
    bool res = true;
    for (final Map<String, Object> temp in _dataList) {
      final bool tag = temp["tag"]! as bool;
      if (!tag) {
        res = false;
        break;
      }
    }
    return res;
  }

  ///title 选择
  // ignore: avoid_positional_boolean_parameters
  void titleSelect(bool value, int row) {
    final Map<String, Object> temp = _dataList[row];
    temp['tag'] = value;
    final List<bool> array = temp['list']! as List<bool>;
    if (value) {
      for (int i = 0; i < array.length; i++) {
        array[i] = true;
      }
    } else {
      for (int i = 0; i < array.length; i++) {
        array[i] = false;
      }
    }
    temp['list'] = array;
    _dataList[row] = temp;
  }

  ///子项选择
  // ignore: avoid_positional_boolean_parameters
  void selectOne(bool value, int row, int item) {
    final List<Map<String, Object>> list = _dataList;
    final Map<String, Object> temp = list[row];
    final List<bool> array = temp["list"]! as List<bool>;
    if (value) {
      array[item] = true;
      bool res = true;
      for (final bool v in array) {
        if (!v) {
          res = false;
          break;
        }
      }
      temp["tag"] = res;
    } else {
      array[item] = false;
      temp["tag"] = false;
    }
    list[row] = temp;
  }
}
