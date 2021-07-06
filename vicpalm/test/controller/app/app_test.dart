import 'package:flutter_test/flutter_test.dart';

import 'package:get/get.dart';

import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';

void main() {
  test('app controller test', () async {
    // 加载控制器
    final _appController = Get.put<AppController>(AppController());

    expect(_appController, Get.find<AppController>());

    expect(_appController.ssdid.value is String, true);
    expect(_appController.ssdid.value.isNotEmpty, true);
    expect(_appController.salt16.value is String, true);
    expect(_appController.salt16.value.isNotEmpty, true);

    await _appController.getAutoRsa();

    expect(
        _appController.rsa.value.modulus != null &&
            _appController.rsa.value.modulus!.isNotEmpty,
        true);
    expect(
        _appController.rsa.value.exponent != null &&
            _appController.rsa.value.exponent!.isNotEmpty,
        true);

    Get.reset();
  });
}
