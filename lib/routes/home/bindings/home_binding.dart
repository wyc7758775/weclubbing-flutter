import 'package:weclubbing/commons/api_client/api_client.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/sp/sp.dart';

import 'package:weclubbing/routes/home/controllers/home_controller.dart';

import 'package:weclubbing/routes/sign/controllers/sign_controller.dart';
import 'package:weclubbing/routes/sign/repositories/sign_repository.dart';

import 'package:weclubbing/routes/user/controllers/user_controller.dart';
import 'package:weclubbing/routes/user/repositories/user_repository.dart';

/// 绑定
class HomeBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() {
      return HomeController();
    });
    Get.lazyPut<SignController>(() {
      return SignController(
        SignRepository(Get.find<ApiClient>()),
        Get.find<SP>().sp,
      );
    });
    Get.lazyPut<UserController>(() {
      return UserController(
        UserRepository(Get.find<ApiClient>()),
        Get.find<SP>().sp,
      );
    });
  }
}
