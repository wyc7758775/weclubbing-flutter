import 'package:flutter_test/flutter_test.dart';

import 'package:get/get.dart';

import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';

/// 懒加载控制器
void lazyPutAppController() {
  Get.lazyPut<AppController>(() => AppController());
}

/// 获取加解密秘钥
Future<bool> getRsa() async {
  final _appController = Get.find<AppController>();

  return _appController.getAutoRsa();
}

/// App 控制器一致性测试
void appControllerConformanceTest() {
  test('App controller conformance test', () {
    expect(Get.find<AppController>(), isInstanceOf<AppController>());
  });
}
