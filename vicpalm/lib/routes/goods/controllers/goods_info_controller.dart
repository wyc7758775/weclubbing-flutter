import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/services/goods_info_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class GoodsInfoController extends GetxController with GoodsInfoService {
  /// 构造
  GoodsInfoController();

  /// 初始化
  Future<void> init() async {}

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();

    initScrollController();
  }

  final _scrollController = ScrollController();

  ///
  final GlobalKey _key1 = GlobalKey();

  ///
  final GlobalKey _key2 = GlobalKey();

  final _currentIndex = 0.obs;

  /// 当前显示模块索引
  int get currentIndex => _currentIndex.value;

  /// 详情区域y
  double detailY = 0;

  /// 购买区域y
  double buyY = 0;

  final _isEnd = false.obs;

  /// 是否拖拽到底
  bool get isEnd => _isEnd.value;

  /// 设置当前显示模块
  set currentIndex(int value) {
    _currentIndex(value);
    double move = 0;
    if (detailY == 0) {
      RenderBox renderBox =
          // ignore: cast_nullable_to_non_nullable
          _key1.currentContext!.findRenderObject() as RenderBox;
      detailY = renderBox.localToGlobal(Offset.zero).dy;
      renderBox =
          // ignore: cast_nullable_to_non_nullable
          _key2.currentContext!.findRenderObject() as RenderBox;
      buyY = renderBox.localToGlobal(Offset.zero).dy;
    }

    if (value == 1) {
      move = detailY;
    } else if (value == 2) {
      move = buyY;
    }
    _scrollController.animateTo(
        value == 0
            ? 0
            : (move
                // + _scrollController.position.pixels
                -
                50 -
                MediaQuery.of(Get.context!).padding.top),
        duration: const Duration(milliseconds: 500),
        curve: Curves.ease);
  }

  /// 滚动控制器
  ScrollController get scrollController => _scrollController;

  ///
  GlobalKey get key2 => _key2;

  ///
  GlobalKey get key1 => _key1;

  /// 初始化滚动监听
  void initScrollController() {
    scrollController.addListener(() {
      if (detailY == 0) {
        RenderBox renderBox =
            // ignore: cast_nullable_to_non_nullable
            _key1.currentContext!.findRenderObject() as RenderBox;
        detailY = renderBox.localToGlobal(Offset.zero).dy;
        renderBox =
            // ignore: cast_nullable_to_non_nullable
            _key2.currentContext!.findRenderObject() as RenderBox;
        buyY = renderBox.localToGlobal(Offset.zero).dy;
      }

      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent) {
        _isEnd(true);
      } else {
        if (_isEnd.value) {
          _isEnd(false);
        }
      }

      final double tempy =
          detailY - 50 - MediaQuery.of(Get.context!).padding.top;

      if (scrollController.position.pixels < tempy && currentIndex != 0) {
        _currentIndex(0);
      } else if (scrollController.position.pixels >= tempy &&
          scrollController.position.pixels < buyY &&
          currentIndex != 1 &&
          !_isEnd.value) {
        _currentIndex(1);
      } else if (scrollController.position.pixels >= buyY &&
          currentIndex != 2) {
        _currentIndex(2);
      } else if (_isEnd.value) {
        _currentIndex(2);
      }
    });
  }

  final _attrIndex = 0.obs;

  /// 获取购买规格索引
  int get attrIndex => _attrIndex.value;

  /// 设置规格索引
  set attrIndex(int value) {
    _attrIndex(value);
  }

  /// 备注
  TextEditingController editingController = TextEditingController();

  ///去购物车
  void toShoppingCart() {
    Get.toNamed<dynamic>(GoodsPageKeys.shoppingCartPage);
  }

  ///去地址管理
  void toReceivingAddressPage() {
    Get.toNamed<dynamic>(AddressPageKeys.receivingAddressPage);
  }

  /// 收藏
  void collection(String contentCode) {
    Get.find<UserCollectionController>()
        .addCollection(contentCode, CollectionType.event);
    // Get.find<UserCollectionController>().cancelCollection(contentCode, CollectionType.event);
  }

  /// 添加购物车
  Future<bool> addShoppingCart(String eventCode, String skuProperties,
      String onshelfCode, int num) async {
    final bool value = await Get.find<ShoppingCartController>()
        .addShoppingCart(eventCode, skuProperties, onshelfCode, num);

    if (value) {
      DSToast.show(text: "添加成功");
    } else {
      DSToast.show(text: "添加失败，请稍后再试");
    }
    return value;
  }

  /// 获取运费
  Future<void> getPostage(
      String productCode, String provinceCode, RxString postage) async {
    final List<String> temp = [];
    temp.add(provinceCode);
    getProLogisticsInfo(productCode, json.encode(temp))
        .then((Map<String, dynamic> value) {
      postage("0.00");
    });
  }
}
