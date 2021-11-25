import 'package:military_training/commons/get_x/get_x.dart';
import 'package:military_training/routes/home/services/home_service.dart';

/// 控制器
class HomeController extends GetxController with HomeService {
  /// 构造
  HomeController();

  /// 初始化
  Future<void> init() async {}

  /// 初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    init();
  }
}
