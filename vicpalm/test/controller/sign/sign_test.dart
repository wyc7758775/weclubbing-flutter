import 'package:flutter_test/flutter_test.dart';

import 'package:get/get.dart';

import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_request_model.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

void main() {
  test('sign controller test', () async {
    final _appController = Get.put<AppController>(AppController());
    expect(_appController, Get.find<AppController>());

    Get.lazyPut<SignController>(() => SignController());
    Get.lazyPut<UserController>(() => UserController());

    final _signController = Get.find<SignController>();
    await _signController.signInWithUsernameAndPassword(
      SignInRequestModel(
        username: '18074927355',
        password: 'lifehale1993',
      ),
    );

    expect(_signController.isSignIn, true);
    Get.reset();
  });
}
