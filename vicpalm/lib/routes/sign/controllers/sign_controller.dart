import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_service.dart';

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
  Future<void> signIn(
      // 用户名
      String username,
      // 密码
      String password,
      // 登录方式(mobile)
      {String loginType = 'mobile'}) async {
    signInWithUsernameAndPassword(username, password, loginType: loginType);
  }

  /// 退出登录逻辑
  @override
  Future<void> signOut() async {
    super.signOut();
  }
}
