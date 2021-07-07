import 'package:flutter_test/flutter_test.dart';

import 'package:get/get.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';

import '../utils/utils.dart';

import 'sign_util.dart';

void main() {
  setUpAllGlobal();

  group('Sign controller test', () {
    signControllerConformanceTest();

    test('Sign in test', () {
      final _signController = Get.find<SignController>();
      expect(_signController.isSignIn, true);
    });
  });
}
