import 'package:com_weclubbing_vicpalm/routes/goods_manage/repositories/delegate_manage_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

///  wzj 2021/9/8 19:26
///  代理管理数据服务层
mixin DelegateManageService {
  ///  接口
  final _delegateManageRepository = DelegateManageRepository();

  ///  用户控制器
  final _userController = UserController();

  ///  我代理的商铺列表
  Future<void> getStorePage() async {}

  ///  代理我的商铺列表
  Future<void> getAgentStorePage() async {}
}
