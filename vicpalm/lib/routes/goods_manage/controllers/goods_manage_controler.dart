import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 商品管理列表控制器
class GoodsManageController extends GetxController with GoodsManageService {
  /// 构造函数初始化
  GoodsManageController();

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 当前商品状态
  List<int> _statuses = [1];

  /// 是否是草稿
  int _draft = 0;

  /// 当前代理商品的商品的状态
  List<int> _agentStatuses = [1];

  /// 用户信息控制器
  final _userController = UserController();

  /// 是否是出厂价
  final bool _isAgent = false;

  /// 当前是否是出于待发布和待审核类别当中
  final _isProduct = false.obs;

  bool get isProduct => _isProduct.value;

  set isProduct(bool value) {
    _isProduct(value);
  }

  /// 自卖列表当前选择的商品状态
  final _shelfGoodsType = '自卖已发布'.obs;

  ///
  String get shelfGoodsType => _shelfGoodsType.value;

  ///
  set shelfGoodsType(String key) {
    _shelfGoodsType(key);
  }

  /// 当前代理商品列表的商品状态
  final _agentGoodsType = '代理售卖中'.obs;

  ///
  String get agentGoodsTyep => _agentGoodsType.value;

  ///
  set agentGoodsType(String key) {
    _agentGoodsType(key);
  }

  ///
  bool get isAgent => _isAgent;

  /// 自卖商品列表控制器
  final shelfGoodsListController = DSListController<GoodsManageReponseList>();

  /// 代理商品列表控制器
  final agentGoodsListController = DSListController<GoodsManageReponseList>();

  /// 还是货源的商品列表控制器
  final agentProductController = DSListController<GoodsManageReponseList>();

  /// 当前商品的列表
  final _goodsListData =
      DSListRequestNetworkResult<GoodsManageReponseList>(data: []).obs;

  ///
  DSListRequestNetworkResult<GoodsManageReponseList> get goodsListData =>
      _goodsListData.value;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// api1 获取自卖商品列表
  Future<DSListRequestNetworkResult<GoodsManageReponseList>> getShelfGoodsList(
      int index) async {
    try {
      if (_signController.isSignIn && _userController.userInfo.id == null) {
        DSToast.show(text: '没登录');
      }
      final int pageIndex = index;
      const int pageLimit = 20;
      final String statuses = json.encode(_statuses);
      final String? storeCode = _userController.userInfo.merchantCode;
      final String? productStoreCode = _userController.userInfo.merchantCode;
      final int draft = _draft;

      final result = await getStorePageByFilter(
        pageIndex,
        pageLimit,
        statuses,
        storeCode!,
        productStoreCode!,
        draft,
      );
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

  /// api2 获取代理商品自列表
  Future<DSListRequestNetworkResult<GoodsManageReponseList>>
      getAgentOnSaleGoodsList(int index) async {
    try {
      if (_signController.isSignIn && _userController.userInfo.id == null) {
        DSToast.show(text: '没登录');
      }

      final int pageIndex = index;
      const int pageLimit = 20;
      final String statuses = json.encode(_agentStatuses);
      final String? storeCode = _userController.userInfo.merchantCode;
      final int draft = _draft;

      final String userId = _userController.userInfo.id!;
      final String productStoreCodeExc = _userController.userInfo.merchantCode!;

      final result = await getAgentOnSaleStorePageByFilter(
          pageIndex, pageLimit, statuses, storeCode!, draft,
          userId: userId, productStoreCodeExc: productStoreCodeExc);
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

  /// api3 获取待发布和待审核的数据列表
  Future<DSListRequestNetworkResult<AgentManageReponseEntityList>>
      getAgentWaitSaleGoodsList(int index) async {
    try {
      if (_signController.isSignIn && _userController.userInfo.id == null) {
        DSToast.show(text: '没登录');
      }

      final int pageIndex = index;
      const int pageLimit = 20;
      final String tagCodes = _userController.userInfo.merchantCode ?? '';
      final String? agentCode = _userController.userInfo.merchantCode;
      final String statuses = json.encode([1, 2, 4]);
      final String productStatuses = json.encode([1, 2, 4]);

      final result = await getAgentProductMyPageByFilter(
        pageIndex,
        pageLimit,
        tagCodes,
        agentCode,
        statuses,
        productStatuses,
      );
      return DSListRequestNetworkResult<AgentManageReponseEntityList>(
          data: result!.xList);
    } catch (error, stackTrace) {
      Logger().debug(
        'getShelfGoods',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return DSListRequestNetworkResult<AgentManageReponseEntityList>(
      noMore: true,
    );
  }

  /// 获取售卖中的商品列表
  Future<void> getTestGoodsList({String? key}) async {
    final List<String> shelfGoodsTypeList = [
      '自卖已发布',
      '自卖已下架',
      '自卖未发布',
      '自卖待审核'
    ];
    final List<String> agentGoodsTypeList = ['代理售卖中', '代理已下架'];
    final List<String> productTypeList = [
      '代理待发布',
      '代理待审核',
    ];
    switch (key) {
      case '自卖已发布':
        _statuses = [1];
        _draft = 0;
        break;
      case '自卖已下架':
        _statuses = [2, 4];
        _draft = 0;
        break;
      case '自卖未发布':
        _statuses = [2, 4];
        _draft = 1;
        break;
      case '自卖待审核':
        _statuses = [5];
        _draft = 0;
        break;
      case '代理售卖中':
        _agentStatuses = [1];
        break;
      case '代理已下架':
        _agentStatuses = [2, 4, 5];
        break;
      default:
        break;
    }
    if (shelfGoodsTypeList.contains(key)) {
      shelfGoodsListController.refresh();
      _shelfGoodsType(key);
    } else if (agentGoodsTypeList.contains(key)) {
      _isProduct(false);
      _agentGoodsType(key);
      agentGoodsListController.refresh();
    } else {
      _isProduct(true);
      _agentGoodsType(key);
      agentGoodsListController.refresh();
    }
  }
}
