import 'package:flutter_test/flutter_test.dart';

import 'package:get/get.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 懒加载控制器
void lazyPutUserController() {
  Get.lazyPut<UserController>(() => UserController());
}

/// 用户控制器一致性测试
void userControllerConformanceTest() {
  test('User controller conformance test', () {
    expect(Get.find<UserController>(), isInstanceOf<UserController>());
  });
}
