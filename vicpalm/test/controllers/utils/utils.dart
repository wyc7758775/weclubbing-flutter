import 'package:flutter_test/flutter_test.dart';

import '../app/app_util.dart';
import '../sign/sign_util.dart';
import '../user/user_util.dart';

void setUpAllGlobal() {
  setUpAll(() async {
    lazyPutAppController();
    lazyPutUserController();
    lazyPutSignController();
    await getRsa();
    await signInWithUsernameAndPassword();
  });
}
