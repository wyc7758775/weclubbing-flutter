import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_spec_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_coupons_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/services/goods_info_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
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

  ///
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
    /*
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
    });*/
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
    Get.toNamed<dynamic>(
      AddressPageKeys.receivingAddressPage,
      parameters: {"needBack": "false"},
    );
  }

  /// 收藏
  Future<void> collection(String contentCode) async {
    final _bool = await Get.find<UserCollectionController>()
        .addCollection(contentCode, CollectionType.event);
    if (_bool) {
      DSToast.show(text: '收藏成功');
    }
    // Get.find<UserCollectionController>().cancelCollection(contentCode, CollectionType.event);
  }

  /// 添加购物车
  Future<bool> addShoppingCart(String eventCode, String skuProperties,
      String onshelfCode, int num) async {
    final userInfo = Get.find<UserController>().userInfo;
    final bool value = await Get.find<ShoppingCartController>().addShoppingCart(
        eventCode, skuProperties, onshelfCode, num,
        refUserCode: userInfo.code);
    if (value) {
      DSToast.show(text: "添加成功");
    } else {
      DSToast.show(text: "添加失败，请稍后再试");
    }
    return value;
  }

  /// 获取运费模板
  Future<void> getPostage(
      String productCode, String provinceCode, RxMap postageModel) async {
    final List<String> temp = [];
    temp.add(provinceCode);
    getProLogisticsInfo(productCode, json.encode(temp))
        .then((Map<String, dynamic> value) {
      postageModel(value);
    });
  }

  /// 计算运费
  void calculationPostage(
    String provinceCode,
    Map<String, dynamic> sku,
    RxString postage,
    RxBool isLogistic,
    int num,
    FerightEbtityList value,
  ) {
    double price = 0;
    bool logistic = false;
    String provinceName = "";
    String decribe = "";

    final List payAreaList = value.chargerDetailList ?? <dynamic>[];

    if (payAreaList.isNotEmpty) {
      for (int i = 0; i < payAreaList.length; i++) {
        final Map item = payAreaList[i] as Map;
        if (item["provinceCode"] != null &&
            item["provinceCode"].toString() == provinceCode) {
          provinceName = item["provinceName"].toString();
          if (item["areaType"].toString() == "1") {
            /// 包邮
            price = 0;
            logistic = true;
          } else if (item["areaType"].toString() == "2") {
            /// 付费
            logistic = true;
            price = (item["basicPrice"] as int).toDouble();
            if (value.chargeType != null &&
                value.chargeType.toString() == "1") {
              int weight = 1;
              if (sku["weight"] != null) {
                weight = sku["weight"] as int;
              }
              if (item["increasePrice"] != null &&
                  item["increaseNum"] != null &&
                  item["proBasicNum"] != null &&
                  (weight * num) > (item["proBasicNum"] as double)) {
                final double increasePrice =
                    (((weight * num - (item["proBasicNum"] as int)) /
                                (item["increaseNum"] as int)) *
                            (item["increasePrice"] as double))
                        .ceilToDouble();

                price += increasePrice;
              }

              /// 满件包邮
              /// 判断是否满件包邮
              if (item["freePostageNum"] as int > 0) {
                if (num * weight >= (item["freePostageNum"] as int)) {
                  price = 0;
                  decribe = "满${g2Kg(item["freePostageNum"] as int)}公斤包邮";
                } else {
                  if (decribe.isNotEmpty) {
                    decribe =
                        "满 ${g2Kg(item["freePostageNum"] as int)}公斤包邮,不满$decribe";
                  } else {
                    decribe = "满 ${g2Kg(item["freePostageNum"] as int)}公斤包邮";
                  }
                }
              }
            } else {
              /// 数据出错，不支持购买
              logistic = false;
            }
            if (provinceName.isNotEmpty &&
                item["proBasicNum"] != null &&
                item["basicPrice"] != null &&
                item["increaseNum"] != null &&
                item["increasePrice"] != null &&
                sku["weight"] != null) {
              decribe =
                  "(单件商品重${g2Kg(sku["weight"] as int)}kg，配送到$provinceName在${g2Kg(item["proBasicNum"] as int)}kg内${fen2Yuan(item["basicPrice"] as int)}元每增${g2Kg(item["increaseNum"] as int)}kg增加${fen2Yuan(item["increasePrice"] as int)}元)";
            }
          } else if (value.chargeType != null &&
              value.chargeType.toString() == "2") {
            if (item["increasePrice"] != null &&
                item["increaseNum"] != null &&
                item["proBasicNum"] != null &&
                num > (item["proBasicNum"] as int)) {
              final double increasePrice =
                  ((num - (item["proBasicNum"] as int)) /
                          (item["increaseNum"] as int)) *
                      (item["increasePrice"] as double);
              price = price + increasePrice;
            }

            if (provinceName.isNotEmpty &&
                item["proBasicNum"] != null &&
                item["basicPrice"] != null) {
              if (item["increasePrice"] != null &&
                  item["increaseNum"] != null) {
                decribe =
                    "(商品配送到$provinceName运费在${item["proBasicNum"]}件内${fen2Yuan(item["basicPrice"] as int)}元";

                if (item["freePostageNum"] != null) {
                  if ((item["increaseNum"] as int) +
                          (item["proBasicNum"] as int) <
                      (item["freePostageNum"] as int)) {
                    decribe = ",不满$decribe";

                    decribe +=
                        "，每增加${item["increaseNum"]}件增加${fen2Yuan(item["increasePrice"] as int)}元)";
                  } else {
                    if (item["increaseNum"].toString() == "1") {
                      decribe += ")";
                    } else {
                      decribe +=
                          "，超过${item["proBasicNum"]}件增加${fen2Yuan(item["increasePrice"] as int)}元)";
                    }
                  }
                } else {
                  decribe +=
                      "，每增加${item["increaseNum"]}件增加${fen2Yuan(item["increasePrice"] as int)}元)";
                }
              } else {
                decribe =
                    "(商品配送到$provinceName运费${fen2Yuan(item["basicPrice"] as int)}元)";
              }
            }

            //满件包邮
            //判断是否是满件包邮

            if (item["freePostageNum"] as int > 0) {
              if (num >= (item["freePostageNum"] as int)) {
                price = 0;

                decribe = '满${item["freePostageNum"]}件包邮';
              } else {
                if (decribe.isNotEmpty) {
                  decribe = '满${item["freePostageNum"]}件包邮$decribe';
                } else {
                  decribe = '满${item["freePostageNum"]}件包邮';
                }
              }
            }
          }
        } else if (item["areaType"].toString() == "3") {
          /// 不支持配送
          logistic = false;
          price = 0;
        }
        break;
      }
    }
    isLogistic(logistic);
    postage(price.toString());
  }

  /// 克转千克
  String g2Kg(int freePostageNum, {bool ellipsis = true}) {
    final num res = freePostageNum / 1000;
    if (ellipsis) {
      return res.toString();
    } else {
      return res.toString();
    }
  }

  /// 分转元
  String fen2Yuan(int fen, {bool ellipsis = true}) {
    final num res = fen / 100;
    if (ellipsis) {
      return res.toString();
    } else {
      return res.toString();
    }
  }

  /// 获取商品规格
  Future<List<GetGoodsSpecListResponseData>> getGoodsSpecLists(
      String productCode) async {
    return getGoodsSpecList(productCode);
  }

  /// 分享后提交已分享
  Future<bool> submitShared(
      {required String eventCode, required String typeCode}) async {
    return await submitSharedService(eventCode: eventCode, typeCode: typeCode);
  }

  /// 1、获取普通优惠券
  Future<List<GoodsCouponsEntity>> getGoodsCouponsLists(
    String onshelfCode,
    String skuProperties,
  ) async {
    return getGoodsCouponList(onshelfCode, skuProperties);
  }

  /// 2、分享赚佣

  /// 3、定位地址
  /// 4、会员系统优惠券、预充值
  /// 5、虚拟商品独立的用户联系方式填写
  /// 6、提交订单
  /// 7、支付

}
