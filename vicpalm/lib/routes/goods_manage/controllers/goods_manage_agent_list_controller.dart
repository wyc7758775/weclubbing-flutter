import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 商品管理列表控制器
class GoodsManageAgentListController extends GetxController
    with GoodsManageService {
  /// 构造函数初始化
  GoodsManageAgentListController();

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户信息控制器
  final _userController = UserController();

  /// 是否是出厂价
  final bool _isAgent = false;

  ///
  bool get isAgent => _isAgent;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 获取商品列表
  Future<DSListRequestNetworkResult<GoodsManageReponseList>> getShelfGoodsList(
      int index, String? type) async {
    try {
      if (_signController.isSignIn && _userController.userInfo.id == null) {
        DSToast.show(text: '没登录');
      }
      final int pageIndex = index;
      const int pageLimit = 20;
      final String statuses = json.encode([2]);
      final String? storeCode = _userController.userInfo.merchantCode;
      final String? productStoreCode = _userController.userInfo.merchantCode;
      const int draft = 0;

      final result = await getStorePageByFilter(
          pageIndex, pageLimit, statuses, storeCode!, productStoreCode!, draft);
      return DSListRequestNetworkResult<GoodsManageReponseList>(
          data: result!.xList);
    } catch (error, stackTrace) {
      Logger().debug(
        'getShelfGoods',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return DSListRequestNetworkResult<GoodsManageReponseList>(
      noMore: true,
    );
  }

  /// 获取售卖中的商品列表
  Future<DSListRequestNetworkResult<GoodsManageReponseList>> getOnSaleGoodsList(
      int index, String? type) async {
    try {
      if (_signController.isSignIn && _userController.userInfo.id == null) {
        DSToast.show(text: '没登录');
      }
      final int pageIndex = index;
      const int pageLimit = 20;
      final String statuses = json.encode([2]);
      final String? storeCode = _userController.userInfo.merchantCode;
      final String? productStoreCode = _userController.userInfo.merchantCode;
      const int draft = 0;

      final result = await getStorePageByFilter(
          pageIndex, pageLimit, statuses, storeCode!, productStoreCode!, draft);
      return DSListRequestNetworkResult<GoodsManageReponseList>(
          data: result!.xList);
    } catch (error, stackTrace) {
      Logger().debug(
        'getShelfGoods',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return DSListRequestNetworkResult<GoodsManageReponseList>(
      noMore: true,
    );
  }
}
