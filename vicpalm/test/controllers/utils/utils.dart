import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import '../app/app_util.dart';
import '../sign/sign_util.dart';
import '../user/user_util.dart';

/// 全局设置
void setGlobal() {
  setUpAllGlobal();
  tearDownAllGlobal();
}

/// 全局启动设置
void setUpAllGlobal() {
  setUpAll(() async {
    lazyPutAppController();
    lazyPutUserController();
    lazyPutSignController();
    await getRsa();
    await signInWithUsernameAndPassword();
  });
}

/// 全局结束设置
void tearDownAllGlobal() {
  tearDownAll(() async {
    Get.reset();
  });
}
