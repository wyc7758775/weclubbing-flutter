import 'package:military_training/commons/get_x/get_x.dart';
import 'package:military_training/routes/message/services/message_service.dart';

/// 控制器
class MessageController extends GetxController with MessageService {
  /// 构造
  MessageController();

  /// 初始化
  Future<void> init() async {}

  /// 初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    init();
  }
}
