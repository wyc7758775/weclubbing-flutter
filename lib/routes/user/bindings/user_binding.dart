import 'package:weclubbing/commons/api_client/api_client.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/sp/sp.dart';

import 'package:weclubbing/routes/user/controllers/User_controller.dart';
import 'package:weclubbing/routes/user/repositories/user_repository.dart';

/// 绑定
class UserBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<UserController>(() {
      return UserController(
        UserRepository(Get.find<ApiClient>()),
        Get.find<SP>().sp,
      );
    });
  }
}
