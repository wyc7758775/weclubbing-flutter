import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';

/// 控制器
class UserController extends GetxController with UserService {
  /// 构造
  UserController();

  /// 初始化
  Future<void> init() async {
    getUserInfo();
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 用户 id
  String? get userId => userInfo.id;
}
