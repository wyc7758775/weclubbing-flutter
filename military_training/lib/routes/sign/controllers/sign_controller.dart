import 'package:military_training/commons/get_x/get_x.dart';
import 'package:military_training/routes/app/controllers/app_controller.dart';
import 'package:military_training/routes/sign/services/sign_service.dart';

/// 控制器
class SignController extends GetxController with SignService {
  /// 构造
  SignController();

  /// app控制器
  final _appController = Get.find<AppController>();

  /// 用户id
  String? get userId => '1';

  /// 是否登录
  bool get isSignIn => false;

  /// 初始化
  Future<void> init() async {}

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }
}
