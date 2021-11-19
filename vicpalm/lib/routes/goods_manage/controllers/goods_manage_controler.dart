import 'dart:convert';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_agent_tag_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_type_entity.dart';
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

  ///
  List<int> _awaitStatuses = [1];

  /// 用户信息控制器
  final _userController = UserController();

  /// 自卖商品列表控制器
  final shelfGoodsListController = DSListController<GoodsManageReponseList>();

  /// 代理商品列表控制器
  final agentGoodsListController = DSListController<GoodsManageReponseList>();

  /// 还是货源的代理商品列表控制器
  final agentProductController =
      DSListController<AgentManageReponseEntityList>();

  /// 货源列表
  final productListContoller = DSListController<ProductManageReponseList>();

  /// 当前商品的列表
  final _goodsListData =
      DSListRequestNetworkResult<GoodsManageReponseList>(data: []).obs;

  ///
  DSListRequestNetworkResult<GoodsManageReponseList> get goodsListData =>
      _goodsListData.value;

  /// 自卖tab商品分类列表
  final _selfGoodsTypeListData = <EventTypesTypeList>[].obs;
  ///
  List<EventTypesTypeList> get selfGoodsTypeListData => _selfGoodsTypeListData;
  ///
  set selfGoodsTypeListData(List<EventTypesTypeList> val) {
    _selfGoodsTypeListData(val);
  }

  /// 代理tab商品分类列表
  final _agentGoodsTypeListData = <EventTypesTypeList>[].obs;
  ///
  List<EventTypesTypeList> get agentGoodsTypeListData => _agentGoodsTypeListData;
  ///
  set agentGoodsTypeListData(List<EventTypesTypeList> val) {
    _agentGoodsTypeListData(val);
  }

  /// 当前代理行业分类列表
  final _agentTagListData = <ProductAgentTagListEntity>[].obs;
  ///
  List<ProductAgentTagListEntity> get agentTagListData =>
      _agentTagListData.toList();
  ///
  set agentTagListData(List<ProductAgentTagListEntity> value) {
    _agentTagListData(value);
  }

  /// 当前货源分类列表
  final _productTypeListData = <ProductTypeTypeList>[].obs;

  ///
  List<ProductTypeTypeList> get productTypeListData =>
      _productTypeListData.toList();

  set productTypeListData(List<ProductTypeTypeList> value) {
    _productTypeListData(value);
  }

  ///自卖tab页类型选择索引
  final _eventTabTagSelectIndex = 0.obs;
  ///
  int get eventTabTagSelectIndex => _eventTabTagSelectIndex.value;
  ///
  set eventTabTagSelectIndex(int value) {
    _eventTabTagSelectIndex(value);
  }

  ///代理tab页类型选择索引
  final _agentTabTagSelectIndex = 0.obs;
  ///
  int get agentTabTagSelectIndex => _agentTabTagSelectIndex.value;
  ///
  set agentTabTagSelectIndex(int value) {
    _agentTabTagSelectIndex(value);
  }

  ///货源tab页类型选择索引
  final _productTabTagSelectIndex = 0.obs;
  ///
  int get productTabTagSelectIndex => _productTabTagSelectIndex.value;
  ///
  set productTabTagSelectIndex(int value) {
    _productTabTagSelectIndex(value);
  }

  ///当前分类tab类型 event agent product
  final _curTabType = "event".obs;
  /// 当前分类tab类型
  String get curTabType => _curTabType.value;
  /// 当前分类tab类型
  set curTabType(String value) {
    _curTabType(value);
  }

  ///搜索关键字
  final _keyword = "".obs;

  ///搜索关键字
  String get keyword => _keyword.value;

  ///搜索关键字
  set keyword(String keyword) {
    _keyword(keyword);
  }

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
      final list = result?.xList ?? [];
      return DSListRequestNetworkResult<GoodsManageReponseList>(
        data: list,
        noMore: list.isEmpty,
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getShelfGoodsList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return DSListRequestNetworkResult<GoodsManageReponseList>(
      noMore: false,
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
        'getAgentOnSaleGoodsList',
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
      final List<int> tempStatuses = [1, 2, 4];
      final int pageIndex = index;
      const int pageLimit = 20;
      // final String tagCodes;
      final String? agentCode = _userController.userInfo.merchantCode;
      final String statuses = json.encode(_awaitStatuses);
      final String productStatuses = json.encode(tempStatuses);
      final result = await getAgentProductMyPageByFilter(
        pageIndex,
        pageLimit,
        null,
        agentCode,
        statuses,
        productStatuses,
      );
      return DSListRequestNetworkResult<AgentManageReponseEntityList>(
          data: result!.xList);
    } catch (error, stackTrace) {
      Logger().debug(
        'getAgentWaitSaleGoodsList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return DSListRequestNetworkResult<AgentManageReponseEntityList>(
      noMore: true,
    );
  }

  /// api4：获取货源的数据列表
  Future<DSListRequestNetworkResult<ProductManageReponseList>>
      getStoreProductList(int index) async {
    try {
      if (_signController.isSignIn && _userController.userInfo.id == null) {
        DSToast.show(text: '没登录');
      }

      final Map<String, List<int>> productStatuses = {
        '货源已发布': [1],
        '货源已下架': [2, 4],
        '货源未发布': [2],
      };

      final productDraft = {
        '货源已发布': null,
        '货源已下架': 0,
        '货源未发布': 1,
      };

      final tempStatuses = productStatuses[_productType];
      final tempDraft = productDraft[_productType];

      final int pageIndex = index;
      final String storeCode = _userController.userInfo.merchantCode ?? '';
      final String statuses = json.encode(tempStatuses);
      final result =
          await getStoreProduct(pageIndex, 20, statuses, storeCode, tempDraft);
      return DSListRequestNetworkResult<ProductManageReponseList>(
          data: result!.xList);
    } catch (error, stackTrace) {
      Logger().debug(
        'getStoreProduct',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return DSListRequestNetworkResult<ProductManageReponseList>(
      noMore: true,
    );
  }

  /// 用在判断代理商品列表中，当前是售卖中或者待发布
  final _currentTagName = '售卖中'.obs;

  ///
  String get currentTagName => _currentTagName.value;
  set currentTagName(String value) {
    _currentTagName(value);
  }

  /// 自卖列表当前选择的商品状态
  final _shelfGoodsType = '自卖已发布'.obs;

  /// 当前自卖商品列表的商品状态
  String get shelfGoodsType => _shelfGoodsType.value;

  ///
  set shelfGoodsType(String key) {
    _shelfGoodsType(key);
  }

  /// 当前代理商品列表的商品状态
  final _agentGoodsType = '代理售卖中'.obs;

  ///
  String get agentGoodsType => _agentGoodsType.value;

  ///
  set agentGoodsType(String key) {
    _agentGoodsType(key);
  }

  /// 当前货源的状态
  final _productType = '货源已发布'.obs;

  ///
  String get productType => _productType.value;
  set productType(String key) {
    _productType(key);
  }

  /// 商品状态tag类型 - 自卖列表
  final _shelfTagList = [
    {'text': '已发布', 'redNumber': '2', 'key': '自卖已发布'},
    {'text': '已下架', 'redNumber': '2', 'key': '自卖已下架'},
    {'text': '未发布', 'redNumber': '20', 'key': '自卖未发布'},
    {'text': '待审核', 'redNumber': '', 'key': '自卖待审核'}
  ];

  ///
  List<Map<String, String>> get shelfTagList => _shelfTagList;

  /// 商品状态tag类型 - 代理商品列表
  final _agentTagList = [
    {'text': '售卖中', 'redNumber': '2', 'key': '代理售卖中'},
    {'text': '待发布', 'redNumber': '2', 'key': '代理待发布'},
    {'text': '待审核', 'redNumber': '20', 'key': '代理待审核'},
    {'text': '已下架', 'redNumber': '', 'key': '代理已下架'}
  ];

  ///
  List<Map<String, String>> get agentTagList => _agentTagList;

  /// 货源状态tag列表
  final _productTagList = [
    {'text': '已发布', 'key': '货源已发布'},
    {'text': '已下架', 'key': '货源已下架'},
    {'text': '未发布', 'key': '货源未发布'},
  ];

  ///
  List<Map<String, String>> get productTagList => _productTagList;

  /// 切换商品列表数据By商品的当前状态
  Future<void> getTestGoodsList({String? key}) async {
    final List<String> shelfGoodsTypeList = [
      '自卖已发布',
      '自卖已下架',
      '自卖未发布',
      '自卖待审核'
    ];
    final List<String> agentGoodsTypeList = ['代理售卖中', '代理已下架'];
    final List<String> agentNoSoleGoodsTypeList = ['代理待发布', '代理待审核'];
    final List<String> productTypeList = ['货源已发布', '货源已下架', '货源未发布'];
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
      case '代理待发布':
        _awaitStatuses = [2];
        break;
      case '代理待审核':
        _awaitStatuses = [1];
        break;
      case '代理已下架':
        _agentStatuses = [2, 4, 5];
        break;
      default:
        break;
    }
    if (shelfGoodsTypeList.contains(key)) {
      _shelfGoodsType(key);
      shelfGoodsListController.refresh();
      curTabType = "event";
      getEventTypeList("self_sell");
    } else if (agentGoodsTypeList.contains(key)) {
      _agentGoodsType(key);
      _currentTagName('售卖中');
      agentGoodsListController.refresh();
      curTabType = "event";
      getEventTypeList("agent");
    } else if (agentNoSoleGoodsTypeList.contains(key)) {
      _agentGoodsType(key);
      _currentTagName('待发布');
      agentProductController.refresh();
      curTabType = "agent";
      getAgentTagListTypeList();
    } else if (productTypeList.contains(key)) {
      _productType(key);
      productListContoller.refresh();
      curTabType = "product";
      getProductTypeList();
    }
  }

  /// 路由带参数初始化数据化
  Map<String, Map<String, Map<String, String>>> routers = {
    '新增实体商品': {
      'key': {
        'value': GoodsManagePageKeys.goodsPlayTypeSelect,
      },
      'parameters': {'goodsTypeTitle': '实体商品玩法'},
    },
    '新增虚拟商品': {
      'key': {
        'value': GoodsManagePageKeys.goodsPlayTypeSelect,
      },
      'parameters': {'goodsTypeTitle': '虚拟商品玩法'},
    },
    '从货源中新建': {
      'key': {
        'value': GoodsManagePageKeys.goodsMange,
      },
      'parameters': {'pageType': '货源管理'},
    },
    '企业货源广场': {
      'key': {'value': GoodsPageKeys.goodsSourceSquare},
      'parameters': {},
    }
  };

  /// 路由跳转 1. key 2.params
  void navRouters(String key) {
    final currentKey = routers[key];
    final currentParameters = currentKey!['parameters'];

    Get.toNamed<dynamic>(currentKey['key']!['value'].toString(),
        parameters: currentParameters);
  }

  /// 获取商品分类
  Future<void> getEventTypeList(String sourceType) async {
    if (_signController.isSignIn && _userController.userInfo.merchantCode != null) {
      final result = await getEventTypeListReq(
          storeCode: _userController.userInfo.merchantCode!,
          statuses: json.encode(_statuses),
          countEvent: 1,
          draft: _draft,
          sourceType: sourceType,
      );
      if (result != null) {
        if (sourceType == 'self_sell') {
          selfGoodsTypeListData = result;
          final allItem = EventTypesTypeList();
          allItem.code = '0';
          allItem.name = '全部';
          allItem.count = 0;
          selfGoodsTypeListData.insert(0, allItem);
        }else {
          agentGoodsTypeListData = result;
          final allItem = EventTypesTypeList();
          allItem.code = '0';
          allItem.name = '全部';
          allItem.count = 0;
          agentGoodsTypeListData.insert(0, allItem);
        }
      }
    }
  }

  /// 获取代理行业分类
  Future<void> getAgentTagListTypeList() async {
    if (_signController.isSignIn && _userController.userInfo.merchantCode != null) {
      final result = await getAgentTagListTypeListReq(statuses: json.encode(_awaitStatuses), agentCode: _userController.userInfo.merchantCode!);
      if (result != null) {
        agentTagListData = result;
        final allItem = ProductAgentTagListEntity();
        allItem.code = '0';
        allItem.name = '全部';
        allItem.count = 0;
        agentTagListData.insert(0, allItem);
      }
    }
  }

  /// 获取货源分类
  Future<void> getProductTypeList() async {
    final result = await getProductTypeListReq(storeCode: '', statuses: '');
    if (result != null && result.typeList != null) {
      productTypeListData = result.typeList!;
      final allItem = ProductTypeTypeList();
      allItem.code = '0';
      allItem.name = '全部';
      allItem.count = 0;
      productTypeListData.insert(0, allItem);
    }
  }
}
