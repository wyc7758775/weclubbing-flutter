import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// create by 韦斌 on 2021/8/16 17:20
/// 说明: 资质认证控制器
class CertificationController extends GetxController {
  /// 初始化
  CertificationController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 授权日期
  final _authorizationDate = DateTime.now().obs;

  /// 获取授权日期
  DateTime get authorizationDate => _authorizationDate.value;

  /// 设置授权日期
  set authorizationDate(DateTime value) {
    _authorizationDate(value);
  }
}
