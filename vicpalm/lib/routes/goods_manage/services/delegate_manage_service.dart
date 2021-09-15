import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/delegate_response.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/proxy_record.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/repositories/delegate_manage_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

///  wzj 2021/9/8 19:26
///  代理管理数据服务层
mixin DelegateManageService {
  ///  接口
  final _delegateManageRepository = DelegateManageRepository();

  ///  用户控制器
  final _userController = UserController();

  ///  我代理的商铺列表（供应商）
  Future<DelegateResponse> getStorePage(int pageIndex, [int? pageLimit]) async {
    if (_userController.userInfo.merchantCode != null) {
      final _result = await _delegateManageRepository.getStorePage(
          pageIndex: pageIndex,
          pageLimit: pageLimit ?? 10,
          agentCode: _userController.userInfo.merchantCode!,
          notOnshelf: 1,
          statuses: json.encode([1, 2]));
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } else {
      DSToast.show(text: '请先登录');
    }
    return DelegateResponse();
  }

  ///  代理我的商铺列表（代理商）
  Future<DelegateResponse> getAgentStorePage(int pageIndex,
      [int? pageLimit]) async {
    if (_userController.userInfo.merchantCode != null) {
      final _result = await _delegateManageRepository.getAgentStorePage(
          pageIndex: pageIndex,
          pageLimit: pageLimit ?? 10,
          storeCode: _userController.userInfo.merchantCode!,
          statuses: json.encode([2]));
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } else {
      DSToast.show(text: '请先登录');
    }
    return DelegateResponse();
  }

  ///  代理记录 代理商tab下代理记录
  ///  agentCode代理人商铺code
  ///  storeCode代理目标商铺code
  Future<ProxyRecord> getMyPage(
      {required int pageIndex,
      int? pageLimit,
      String? statuses,
      required String agentCode,
      String? storeCode}) async {
    final _result = await _delegateManageRepository.getMyPage(
        pageIndex: pageIndex,
        pageLimit: pageLimit ?? 10,
        agentCode: agentCode,
        storeCode: storeCode,
        productStatuses: json.encode([1]),
        statuses: statuses ?? json.encode([1, 2, 3]));
    if (_result.result && _result.data != null) {
      return _result.data!;
    }
    return ProxyRecord();
  }

  ///  代理记录 产品代理列表（申请我的）
  Future<ProxyRecord> getAgentPage({
    required int pageIndex,
    int? pageLimit,
    String? productCode,
    String? storeCode,
    String? agentCode,
  }) async {
    final _result = await _delegateManageRepository.getAgentPage(
        pageIndex: pageIndex,
        pageLimit: pageLimit ?? 10,
        storeCode: storeCode,
        agentCode: agentCode,
        productCode: productCode,
        statuses: json.encode([1]),
        productStatuses: json.encode([1, 2]));
    if (_result.result && _result.data != null) {
      return _result.data!;
    }
    return ProxyRecord();
  }

  ///  开启一键代理  storeCode传当前item的商家code
  Future<ApiClientResult> agentAllSave({required String storeCode}) async {
    if (_userController.userInfo.merchantCode != null) {
      try {
        final _result = await _delegateManageRepository.agentAllSave(
            storeCode: storeCode,
            agentCode: _userController.userInfo.merchantCode!);
        return _result;
      } catch (e) {
        Logger().debug("agentAllSave", error: e);
      }
    }
    return const ApiClientResult<dynamic>();
  }

  ///  关闭一键代理  storeCode传当前item的商家code
  Future<ApiClientResult> agentAllCancel({required String storeCode}) async {
    if (_userController.userInfo.merchantCode != null) {
      try {
        final _result = await _delegateManageRepository.agentAllCancel(
            storeCode: storeCode,
            agentCode: _userController.userInfo.merchantCode!);
        return _result;
      } catch (e) {
        Logger().debug("agentAllCancel", error: e);
      }
    }
    return const ApiClientResult<dynamic>();
  }

  ///  全部取消代理
  //  供应商tab下 storeCode传当前item的商家code
  Future<ApiClientResult> cancelAll({required String storeCode}) async {
    if (_userController.userInfo.merchantCode != null) {
      try {
        final _result = await _delegateManageRepository.cancelAll(
            storeCode: storeCode,
            agentCode: _userController.userInfo.merchantCode!);
        return _result;
      } catch (e) {
        Logger().debug("agentAllCancel", error: e);
      }
    }
    return const ApiClientResult<dynamic>();
  }

  ///  取消代理权
  //  供应商tab下  agentCode传当前item的商家code
  Future<ApiClientResult> rejectAll({required String agentCode}) async {
    if (_userController.userInfo.merchantCode != null) {
      try {
        final _result = await _delegateManageRepository.rejectAll(
            storeCode: _userController.userInfo.merchantCode!,
            cancelAll: '1',
            agentCode: agentCode);
        return _result;
      } catch (e) {
        Logger().debug("rejectAll", error: e);
      }
    }
    return const ApiClientResult<dynamic>();
  }
}
