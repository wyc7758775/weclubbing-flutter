import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/delegate_agent_info.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/delegate_supplier_info.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/delegate_manage_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 代理管理控制器
class DelegateManageController extends GetxController
    with DelegateManageService {
  /// 初始化控制器
  DelegateManageController();

  final _userController = UserController();

  /// 供应商列表
  final supplierList = <DelegateSupplierInfo>[].obs;

  /// 代理商列表
  final agentList = <DelegateAgentInfo>[].obs;

  /// 初始化
  @override
  void onInit() {
    super.onInit();

    //代理商tab下的代理记录
    // storeCode 传自己的商家code
    // agentCode 代理商的商家code,
    // getMyPage(
    //     pageIndex: 1,
    //     agentCode: "1631927096982109398",
    //     storeCode: _userController.userInfo.merchantCode,
    //     statuses: json.encode([1, 2, 3]));

    //  取消代理权
    rejectAll(agentCode: '1631927096982109398');
  }

  /// 获取供应商列表
  Future<void> getSupplierList({required int pageIndex}) async {
    getStorePage(pageIndex);
  }

  /// 获取代理商列表
  Future<void> getAgentList({required int pageIndex}) async {
    getAgentStorePage(pageIndex);
  }

  /// 退出厂商所有代理  renderContentView
  Future<bool> quitSupplierDelegate(int id) async {
    cancelAll(storeCode: '1631727062519104758');
    return true;
  }

  /// 开启一键代理
  Future<bool> delegateAll(int id) async {
    //  storeCode传当前item的商家code
    await agentAllSave(storeCode: '1631727062519104758');
    return true;
  }

  /// 取消一键代理
  Future<bool> cancelSupplierDelegate(int id) async {
    //  storeCode传当前item的商家code
    await agentAllCancel(storeCode: '1631727062519104758');
    return true;
  }

  /// 获取货源待编辑列表
  Future<void> getGoodsSourceList({required int pageIndex}) async {
    //供应商tab下的代理记录
    // agentCode  自己的商家code
    // storeCode  供应商的商家code
    getMyPage(
        pageIndex: pageIndex,
        agentCode: _userController.userInfo.merchantCode!,
        storeCode: "1631727062519104758",
        statuses: json.encode([2]));
  }

  /// 获取货源代理详情
  Future<void> getGoodsSourceEditDetails({required int code}) async {}

  /// 发布商品
  Future<bool> submitGoodsDelegate() async {
    return true;
  }

  ///
}
