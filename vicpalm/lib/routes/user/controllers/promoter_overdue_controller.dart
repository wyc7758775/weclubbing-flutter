import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/promote_service.dart';

/// create by 韦斌 on 2021/10/29 10:15
/// 说明: 过期企业管理控制器
class PromoterOverdueController extends GetxController with PromoteService {
  /// 初始化
  PromoterOverdueController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}
}
