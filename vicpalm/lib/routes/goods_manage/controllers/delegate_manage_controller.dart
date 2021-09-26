import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/delegate_response.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/proxy_record.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/delegate_manage_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 代理管理控制器
class DelegateManageController extends GetxController
    with DelegateManageService {
  /// 初始化控制器
  DelegateManageController();

  final _userController = UserController();

  /// 供应商列表
  final supplierList = <DelegateResponseList>[].obs;

  /// 供应商代理记录
  final supplierDelegateRecord = <ProxyRecordList>[].obs;

  /// 代理商列表
  final agentList = <DelegateResponseList>[].obs;

  /// 代理商代理记录
  final agentDelegateRecord = <ProxyRecordList>[].obs;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 获取供应商列表
  Future<void> getSupplierList(
      {required int pageIndex,
      required EasyRefreshController controller}) async {
    getStorePage(pageIndex).then((value) {
      supplierList.addAll(value.xList ?? []);
      if (supplierList.length == value.count) {
        controller.finishLoad(noMore: true);
      }
    });
  }

  /// 获取代理商列表
  Future<void> getAgentList(
      {required int pageIndex,
      required EasyRefreshController controller}) async {
    getAgentStorePage(pageIndex).then((value) {
      agentList.addAll(value.xList ?? []);
      if (agentList.length == value.count) {
        controller.finishLoad(noMore: true);
      }
    });
  }

  /// 退出厂商所有代理  renderContentView
  Future<bool> quitSupplierDelegate(String storeCode) async {
    final result = await cancelAll(storeCode: storeCode);
    if (result.result) {
      return true;
    } else {
      DSToast.show(text: result.message);
      return false;
    }
  }

  /// 取消代理商代理
  Future<bool> cancelAgentDelegate(String agentCode) async {
    final result = await rejectAll(agentCode: agentCode);
    if (result.result) {
      return true;
    } else {
      DSToast.show(text: result.message);
      return false;
    }
  }

  /// 开启一键代理
  Future<bool> delegateAll(String storeCode) async {
    //  storeCode传当前item的商家code
    final result = await agentAllSave(storeCode: storeCode);
    if (result.result) {
      return true;
    } else {
      DSToast.show(text: result.message);
      return false;
    }
  }

  /// 取消一键代理
  Future<bool> cancelSupplierDelegate(String storeCode) async {
    //  storeCode传当前item的商家code
    final result = await agentAllCancel(storeCode: storeCode);
    if (result.result) {
      return true;
    } else {
      DSToast.show(text: result.message);
      return false;
    }
  }

  /// 获取货源待编辑列表    供应商代理记录
  Future<void> getGoodsSourceList(
      {required int pageIndex,
      required String storeCode,
      required EasyRefreshController controller}) async {
    //供应商tab下的代理记录
    // agentCode  自己的商家code
    // storeCode  供应商的商家code
    getMyPage(
        pageIndex: pageIndex,
        agentCode: _userController.userInfo.merchantCode!,
        storeCode: storeCode,
        statuses: json.encode([2])).then((value) {
      supplierDelegateRecord.addAll(value.xList ?? []);
      if (supplierDelegateRecord.length == value.count) {
        controller.finishLoad(noMore: true);
      }
    });
  }

  /// 代理商代理记录
  Future<void> getAgentDelegateList(
      {required int pageIndex,
      required String agentCode,
      required EasyRefreshController controller}) async {
    //代理商tab下的代理记录
    // storeCode 传自己的商家code
    // agentCode 代理商的商家code,
    getMyPage(
        pageIndex: 1,
        agentCode: agentCode,
        storeCode: _userController.userInfo.merchantCode,
        statuses: json.encode([1, 2, 3])).then((value) {
      agentDelegateRecord.addAll(value.xList ?? []);
      if (agentDelegateRecord.length == value.count) {
        controller.finishLoad(noMore: true);
      }
    });
  }

  /// 获取货源代理详情
  Future<void> getGoodsSourceEditDetails({required int code}) async {}

  /// 发布商品
  Future<bool> submitGoodsDelegate() async {
    return true;
  }

  ///
}
