import 'package:weclubbing/commons/api_client/api_client.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/sp/sp.dart';

import 'package:weclubbing/routes/app/controllers/app_controller.dart';
import 'package:weclubbing/routes/app/repositories/app_repository.dart';

/// 绑定
class AppBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<AppController>(() {
      return AppController(
        AppRepository(Get.find<ApiClient>().dio),
        Get.find<SP>().sp,
      );
    });
  }
}
