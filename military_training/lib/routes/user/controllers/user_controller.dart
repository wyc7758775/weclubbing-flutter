import 'package:military_training/routes/user/model/user_info.dart';
import 'package:military_training/routes/user/services/user_service.dart';
import 'package:get/get.dart';

///
class UserController with UserService {
  ///
  factory UserController() => _getInstance();

  ///
  static UserController get instance => _getInstance();

  // 静态私有成员，没有初始化
  static UserController? _instance;

  // 私有构造函数
  UserController._internal() {
    // 初始化
  }

  /// 用户数据
  final userInfo = UserInfo().obs;

  /// 是否登陆
  bool get isLogin => userInfo.value.id != null;

  // 静态、同步、私有访问点
  static UserController _getInstance() {
    _instance ??= UserController._internal();
    return _instance!;
  }

  /// 账号登陆
  Future<void> loginAccount() async {
    userInfo(UserInfo()..id = 0);
  }

  /// 手机号登陆
  Future<void> loginPhone() async {}

  /// 发送验证码
  Future<void> sendCode({required String phone}) async {}

  /// 获取用户信息
  Future<UserInfo> getUserInfo() async {
    return UserInfo();
  }

  /// 注册
  Future<void> register() async {}
}
