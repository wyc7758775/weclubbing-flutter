import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/service.dart';

/// 视频列表控制器
class LiveStartVideoListController extends GetxController with LiveService {
  /// 初始化
  LiveStartVideoListController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}
}
