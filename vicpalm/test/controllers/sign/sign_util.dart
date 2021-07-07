import 'package:flutter_test/flutter_test.dart';

import 'package:get/get.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_request_model.dart';

/// l懒加载控制器
void lazyPutSignController() {
  Get.lazyPut<SignController>(() => SignController());
}

/// 账号密码登录
Future<bool> signInWithUsernameAndPassword() async {
  final _signController = Get.find<SignController>();
  return _signController.signInWithUsernameAndPassword(
    SignInRequestModel(
      username: '18074927355',
      password: 'lifehale1993',
    ),
  );
}

/// 登录控制器一致性测试
void signControllerConformanceTest() {
  test('Sign controller conformance test', () {
    expect(Get.find<SignController>(), isInstanceOf<SignController>());
  });
}
