import 'dart:convert';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_agent_tag_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 商品管理列表控制器
class GoodsManageController extends GetxController with GoodsManageService {
  /// 构造函数初始化
  GoodsManageController();

  /// 商品管理列表初始化tabIndex：0，1
  int initTabIndex = 0;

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
  List<ProductAgentTagListEntity> get agentTagListData => _agentTagListData;
  ///
  set agentTagListData(List<ProductAgentTagListEntity> value) {
    _agentTagListData(value);
  }

  ///自卖tab页类型选择code
  final _selfTabCategoryCode = "0".obs;
  ///
  String get selfTabCategoryCode => _selfTabCategoryCode.value;
  ///
  set selfTabCategoryCode(String value) {
    _selfTabCategoryCode(value);
  }

  ///代理tab页商品类型选择code
  final _agentTabEventCategoryCode = "0".obs;
  ///
  String get agentTabEventCategoryCode => _agentTabEventCategoryCode.value;
  ///
  set agentTabEventCategoryCode(String value) {
    _agentTabEventCategoryCode(value);
  }

  ///代理tab页行业代理类型选择code
  final _agentTabTagTagCodes = "0".obs;
  ///
  String get agentTabTagTagCodes => _agentTabTagTagCodes.value;
  ///
  set agentTabTagTagCodes(String value) {
    _agentTabTagTagCodes(value);
  }

  ///自卖列表搜索关键字
  final _selfKeyword = "".obs;

  ///
  String get selfKeyword => _selfKeyword.value;

  ///
  set selfKeyword(String keyword) {
    _selfKeyword(keyword);
  }

  ///代理列表搜索关键字
  final _agentKeyword = "".obs;

  ///
  String get agentKeyword => _agentKeyword.value;

  ///
  set agentKeyword(String keyword) {
    _agentKeyword(keyword);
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
      final String? categoryCode = selfTabCategoryCode != "0" ? selfTabCategoryCode : null;
      final result = await getStorePageByFilter(
        pageIndex:pageIndex,
        pageLimit:pageLimit,
        statuses:statuses,
        storeCode:storeCode,
        productStoreCode:productStoreCode,
        draft:draft,
        keyword: selfKeyword,
        categoryCode: categoryCode,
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

      final String? categoryCode = agentTabEventCategoryCode != "0" ? agentTabEventCategoryCode : null;

      final result = await getAgentOnSaleStorePageByFilter(
          pageIndex, pageLimit, statuses, storeCode!, draft,
          userId: userId,
          productStoreCodeExc: productStoreCodeExc,
          keyword: agentKeyword,
          categoryCode: categoryCode,
      );
      final list = result?.xList ?? [];
      return DSListRequestNetworkResult<GoodsManageReponseList>(
        data: list,
        noMore: list.isEmpty,
      );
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
      final String? tagCodes = agentTabTagTagCodes != "0" ? json.encode([agentTabTagTagCodes]) : null;
      final result = await getAgentProductMyPageByFilter(
        pageIndex: pageIndex,
        pageLimit: pageLimit,
        agentCode: agentCode,
        statuses: statuses,
        productStatuses: productStatuses,
        keyword: agentKeyword,
        tagCodes: tagCodes,
      );
      final list = result?.xList ?? [];
      return DSListRequestNetworkResult<AgentManageReponseEntityList>(
        data: list,
        noMore: list.isEmpty,
      );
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

  ///
  final List<String> agentGoodsTypeList = ['代理售卖中', '代理已下架'];
  ///
  final List<String> agentNoSoleGoodsTypeList = ['代理待发布', '代理待审核'];

  /// 切换商品列表数据By商品的当前状态
  Future<void> getTestGoodsList({String? key}) async {
    final List<String> shelfGoodsTypeList = [
      '自卖已发布',
      '自卖已下架',
      '自卖未发布',
      '自卖待审核'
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
    } else if (agentGoodsTypeList.contains(key)) {
      _agentGoodsType(key);
      _currentTagName('售卖中');
      agentGoodsListController.refresh();
    } else if (agentNoSoleGoodsTypeList.contains(key)) {
      _agentGoodsType(key);
      _currentTagName('待发布');
      agentProductController.refresh();
    }
  }

  /// 路由跳转 1. key 2.params
  void navRouters(String key, {String? typeCode, String? productTypeCode, String? code}) {
    final eventTypeMap = <String, EventType>{
      'inreward': EventType.inreward,
      'original': EventType.orginal,
      'universalRebate': EventType.universalRebate,
    };

    if (key == "新增实体商品") {
      Get.toNamed<dynamic>(GoodsManagePageKeys.goodsPlayTypeSelect, arguments: {
        'sceneType': GoodsPublishSceneType.eventNew,
        'isVirtual': false
      });
    } else if (key == "新增虚拟商品") {
      Get.toNamed<dynamic>(GoodsManagePageKeys.goodsPlayTypeSelect, arguments: {
        'sceneType': GoodsPublishSceneType.eventNew,
        'isVirtual': true
      });
    } else if (key == "企业货源广场") {
      Get.toNamed<dynamic>(GoodsPageKeys.goodsSourceSquare);
    } else if (key == "商品编辑") {
      if (typeCode != null &&
          code != null &&
          productTypeCode != null &&
          eventTypeMap.containsKey(typeCode)) {
        EventType eventType = eventTypeMap[typeCode]!;
        Get.toNamed<dynamic>(GoodsManagePageKeys.goodsForm, arguments: {
          'sceneType': GoodsPublishSceneType.eventEdit,
          'eventType': eventType,
          'code': code,
          'isVirtual': GoodsManageConstantsKeys.typeCodeVirtualList
              .contains(productTypeCode),
        });
      }
    } else if (key == "一键发布" && productTypeCode != null && code != null) {
      Get.toNamed<dynamic>(GoodsManagePageKeys.goodsPlayTypeSelect, arguments: {
        'sceneType': GoodsPublishSceneType.productEventNew,
        'code': code,
        'isVirtual': GoodsManageConstantsKeys.typeCodeVirtualList
            .contains(productTypeCode),
      });
    }
  }

  ///获取商品/代理行业分类
  Future<void> getTypeList({String? key, required GoodsListType goodsListType}) async {
    if (goodsListType == GoodsListType.shelf) {
      getEventTypeList("self_sell");
    }else {
      //代理tab页分类
      if (key != null && agentNoSoleGoodsTypeList.contains(key)) {
        //行业分类
        getAgentTagListTypeList();
      }else {
        //商品分类
        getEventTypeList("agent");
      }
    }
  }

  /// 获取商品分类 self_sell agent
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
          bool isFindCategoryCode = false;
          for (int i = 0; i < selfGoodsTypeListData.length; i++) {
            if (selfTabCategoryCode == selfGoodsTypeListData[i].code) {
              isFindCategoryCode = true;
              break;
            }
          }
          if (!isFindCategoryCode) selfTabCategoryCode = "0";
          final allItem = EventTypesTypeList();
          allItem.code = '0';
          allItem.name = '全部';
          allItem.count = 0;
          selfGoodsTypeListData.insert(0, allItem);
        }else {
          agentGoodsTypeListData = result;
          bool isFindCategoryCode = false;
          for (int i = 0; i < agentGoodsTypeListData.length; i++) {
            if (agentTabEventCategoryCode == agentGoodsTypeListData[i].code) {
              isFindCategoryCode = true;
              break;
            }
          }
          if (!isFindCategoryCode) agentTabEventCategoryCode = "0";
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
        bool isFindCategoryCode = false;
        for (int i = 0; i < agentTagListData.length; i++) {
          if (agentTabTagTagCodes == agentTagListData[i].code) {
            isFindCategoryCode = true;
            break;
          }
        }
        if (!isFindCategoryCode) agentTabTagTagCodes = "0";
        final allItem = ProductAgentTagListEntity();
        allItem.code = '0';
        allItem.name = '全部';
        allItem.count = 0;
        agentTagListData.insert(0, allItem);
      }
    }
  }

  /// 更新商品状态，上下架
  /// * 参数
  ///
  /// * [eventCode] 类型: [String], 商品code
  /// * [status] 类型: [int], 1：上架， 2：下架
  /// * [key] 类型: [String], 当前tab页
  Future<void> eventItemUpdateStatus(String eventCode, int status, String key) async {
    eventUpdateStatus(eventCode, status).then((value) {
      if (value) {
        //重新刷新列表
        getTestGoodsList(key: key);
        //重新刷新分类
        String type = agentGoodsTypeList.contains(key) ? "agent" : "self_sell";
        getEventTypeList(type);
      }
    });
  }

  /// 删除商品
  /// * 参数
  ///
  /// * [eventCode] 类型: [String], 商品code
  /// * [typeCode] 类型: [String], 商品类型，typeCode
  /// * [key] 类型: [String], 当前tab页
  Future<void> eventItemCancel(String eventCode, String typeCode, String key) async {
    eventCancel(eventCode, typeCode).then((value) {
      if (value) {
        //重新刷新列表
        getTestGoodsList(key: key);
        //重新刷新分类
        String type = agentGoodsTypeList.contains(key) ? "agent" : "self_sell";
        getEventTypeList(type);
      }
    });
  }

  /// 退出代理
  /// * 参数
  ///
  /// * [code] 类型: [String], code
  /// * [key] 类型: [String], 当前tab页
  Future<void> productCancelAgent(String code, String key) async {
    eventAgent(code).then((value) {
      if (value) {
        //重新刷新列表
        getTestGoodsList(key: key);
        //重新刷新分类
        getAgentTagListTypeList();
      }
    });
  }
}
