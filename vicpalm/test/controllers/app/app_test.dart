import 'package:flutter_test/flutter_test.dart';

import 'package:get/get.dart';

import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';

import '../utils/utils.dart';

import 'app_util.dart';

void main() {
  setUpAllGlobal();
  group('App controller test', () {
    appControllerConformanceTest();

    test('App controller ssdid test', () {
      final _appController = Get.find<AppController>();

      expect(_appController.ssdid is String, true);
      expect(_appController.ssdid.isNotEmpty, true);
    });
    test('App controller salt16 test', () {
      final _appController = Get.find<AppController>();

      expect(_appController.salt16 is String, true);
      expect(_appController.salt16.isNotEmpty, true);
    });
    test('App controller rsa test', () {
      final _appController = Get.find<AppController>();

      expect(
          _appController.rsa.modulus != null &&
              _appController.rsa.modulus!.isNotEmpty,
          true);
      expect(
          _appController.rsa.exponent != null &&
              _appController.rsa.exponent!.isNotEmpty,
          true);
    });
  });
}
