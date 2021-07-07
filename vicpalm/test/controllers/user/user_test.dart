import 'package:flutter_test/flutter_test.dart';

import 'package:get/get.dart';

import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

import '../utils/utils.dart';

import 'user_util.dart';

void main() {
  setUpAllGlobal();

  group('User controller test', () {
    userControllerConformanceTest();

    test('User controller userInfo test', () {
      final _userController = Get.find<UserController>();

      expect(_userController.userInfo.id != null, true);
    });
  });
}
