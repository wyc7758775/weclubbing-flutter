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

/// 货源管理列表控制器
class ProductManageController extends GetxController with GoodsManageService {
  /// 构造函数初始化
  ProductManageController();

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户信息控制器
  final _userController = UserController();

  /// 货源列表
  final productListContoller = DSListController<ProductManageReponseList>();

  /// 当前货源分类列表
  final _productTypeListData = <ProductTypeTypeList>[].obs;

  ///
  List<ProductTypeTypeList> get productTypeListData => _productTypeListData;

  set productTypeListData(List<ProductTypeTypeList> value) {
    _productTypeListData(value);
  }

  ///自卖列表搜索关键字
  final _keyword = "".obs;

  ///
  String get keyword => _keyword.value;

  ///
  set keyword(String keyword) {
    _keyword(keyword);
  }

  ///货源分类选择code
  final _categoryCode = "0".obs;
  ///
  String get categoryCode => _categoryCode.value;
  ///
  set categoryCode(String value) {
    _categoryCode(value);
  }

  /// 当前货源状态
  List<int> _statuses = [1];

  /// 是否是草稿
  int? _draft;

  ///
  int? _hidden;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// api4：获取货源的数据列表
  Future<DSListRequestNetworkResult<ProductManageReponseList>>
      getStoreProductList(int index) async {
    try {
      if (_signController.isSignIn && _userController.userInfo.id == null) {
        DSToast.show(text: '没登录');
      }

      final int pageIndex = index;
      final String storeCode = _userController.userInfo.merchantCode ?? '';
      final String statuses = json.encode(_statuses);
      final String? category = categoryCode != "0" ? categoryCode : null;
      final result = await getStoreProduct(
          pageIndex: pageIndex,
          storeCode: storeCode,
          draft: _draft,
          statuses: statuses,
          keyword: keyword,
          pageLimit: 20,
          categoryCode: category,
          hidden: _hidden,
      );
      final list = result?.xList ?? [];
      return DSListRequestNetworkResult<ProductManageReponseList>(
        data: list,
        noMore: list.isEmpty,
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getStoreProductList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return DSListRequestNetworkResult<ProductManageReponseList>(
      noMore: true,
    );
  }

  /// 当前货源的状态
  final _productType = '货源已发布'.obs;

  ///
  String get productType => _productType.value;
  set productType(String key) {
    _productType(key);
  }

  /// 货源状态tag列表
  final _productTagList = [
    {'text': '已发布', 'key': '货源已发布'},
    {'text': '已下架', 'key': '货源已下架'},
    {'text': '未发布', 'key': '货源未发布'},
    {'text': '公开', 'key': '货源公开'},
    {'text': '私密', 'key': '货源私密'},
  ];

  ///
  List<Map<String, String>> get productTagList => _productTagList;

  ///
  Future<void> getProductList({String? key}) async {
    switch (key) {
      case '货源已发布':
        _statuses = [1];
        _draft = null;
        _hidden = null;
        break;
      case '货源已下架':
        _statuses = [2, 4];
        _draft = 0;
        _hidden = null;
        break;
      case '货源未发布':
        _statuses = [2];
        _draft = 1;
        _hidden = null;
        break;
      case '货源公开':
        _statuses = [1, 2, 4];
        _draft = null;
        _hidden = 0;
        break;
      case '货源私密':
        _statuses = [1, 2, 4];
        _draft = null;
        _hidden = 1;
        break;
      default:
        break;
    }

    _productType(key);
    productListContoller.refresh();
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

  /// 获取货源分类
  Future<void> getProductTypeList() async {
    final String storeCode = _userController.userInfo.merchantCode ?? '';
    final String statuses = json.encode(_statuses);

    final result = await getProductTypeListReq(storeCode: storeCode, statuses: statuses, showHidden: _hidden);
    if (result != null && result.typeList != null) {
      productTypeListData = result.typeList!;
      bool isFindCategoryCode = false;
      for (int i = 0; i < productTypeListData.length; i++) {
        if (categoryCode == productTypeListData[i].code) {
          isFindCategoryCode = true;
          break;
        }
      }
      if (!isFindCategoryCode) categoryCode = "0";

      final allItem = ProductTypeTypeList();
      allItem.code = '0';
      allItem.name = '全部';
      allItem.count = 0;
      productTypeListData.insert(0, allItem);
    }
  }

  /// 货源上下架
  /// * 参数
  ///
  /// * [productCode] 类型: [String], 货源code
  /// * [status] 类型: [int], 1：上架， 2：下架
  Future<void> productItemUpdateStatus(String productCode, int status, String key) async {
    productUpdateStatus(productCode, status).then((value) {
      if (value) {
        //重新刷新列表
        getProductList(key: key);
        //重新刷新分类
        getProductTypeList();
      }
    });
  }

  /// 删除货源
  /// * 参数
  ///
  /// * [productCode] 类型: [String], 货源code
  Future<void> productItemCancel(String productCode, String key) async {
    productCancel(productCode).then((value) {
      if (value) {
        //重新刷新列表
        getProductList(key: key);
        //重新刷新分类
        getProductTypeList();
      }
    });
  }
}
