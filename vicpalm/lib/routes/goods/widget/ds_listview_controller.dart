import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';

///
extension DSListViewController on EasyRefreshController {
  /// 设置listview状态
  void setState({bool? state}) {
    DSListViewNotifier().state(state);
  }

  /// 加载出错
  void loadError(String msg) {}

  /// 加载完成
  void loadFinish() {}

  /// 加载无数据
  void loadNullData() {
    DSListViewNotifier().state();
  }
}

///
class DSListViewNotifier {
  static final DSListViewNotifier _instance = DSListViewNotifier._internal();

  ///
  factory DSListViewNotifier() {
    return _instance;
  }

  DSListViewNotifier._internal();

  ///
  final state = false.obs;
}
