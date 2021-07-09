import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/models/sign_in_request_model.dart';

/// 控制器
class SignController extends GetxController with SignService {
  /// 构造
  SignController();

  /// 初始化
  void init() {
    getSignInDataFromCache();
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 登录逻辑
  Future<void> signIn(SignInRequestModel params) async {
    signInWithUsernameAndPassword(params);
  }

  /// 退出登录逻辑
  @override
  Future<void> signOut() async {
    super.signOut();
  }
}
