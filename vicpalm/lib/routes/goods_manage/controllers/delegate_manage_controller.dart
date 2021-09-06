import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/delegate_agent_info.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/delegate_supplier_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';

/// 商品管理商品item控制器
class DelegateManageController extends GetxController with UserService {
  /// 初始化控制器
  DelegateManageController();

  /// 供应商列表
  final supplierList = <DelegateSupplierInfo>[].obs;

  /// 代理商列表
  final agentList = <DelegateAgentInfo>[].obs;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 获取供应商列表
  Future<void> getSupplierList({required int pageIndex}) async {}

  /// 获取代理商列表
  Future<void> getAgentList({required int pageIndex}) async {}

  /// 退出厂商所有代理
  Future<bool> quitSupplierDelegate(int id) async {
    return true;
  }

  /// 开启一键代理
  Future<bool> delegateAll(int id) async {
    return true;
  }

  /// 取消一键代理
  Future<bool> cancelSupplierDelegate(int id) async {
    return true;
  }

  /// 获取货源待编辑列表
  Future<void> getGoodsSourceList({required int pageIndex}) async {}

  /// 获取货源代理详情
  Future<void> getGoodsSourceEditDetails({required int code}) async {}

  /// 发布商品
  Future<bool> submitGoodsDelegate() async {
    return true;
  }

  ///
}
