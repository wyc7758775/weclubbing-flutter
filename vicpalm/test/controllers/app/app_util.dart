import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

/// 懒加载控制器
void lazyPutAppController() {
  Get.lazyPut<AppController>(() => AppController());
}

/// 获取加解密秘钥
Future<bool> getRsa() async {
  final _appController = Get.find<AppController>();
  final _rsa = await _appController.getAutoRsa();
  return _rsa != null && _rsa.exponent != null && _rsa.modulus != null;
}

/// App 控制器一致性测试
void appControllerConformanceTest() {
  test('App controller conformance test', () {
    expect(Get.find<AppController>(), isInstanceOf<AppController>());
  });
}
