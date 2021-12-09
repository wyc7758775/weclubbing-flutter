import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/red_point/services/red_point_service.dart';

/// 控制器
class RedPointController extends GetxController with RedPointService {
  /// 初始化
  RedPointController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    getRedPoints();
  }
}
