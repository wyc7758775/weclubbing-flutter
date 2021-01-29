import 'package:weclubbing/commons/api_client/api_client.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/sp/sp.dart';

import 'package:weclubbing/routes/sign/controllers/sign_controller.dart';
import 'package:weclubbing/routes/sign/repositories/sign_repository.dart';

/// 绑定类
class SignBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<SignController>(() {
      return SignController(
        SignRepository(Get.find<ApiClient>()),
        Get.find<SP>().sp,
      );
    });
  }
}
