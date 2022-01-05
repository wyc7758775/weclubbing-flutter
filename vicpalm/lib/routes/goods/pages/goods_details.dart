import 'dart:convert';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_submit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_spec_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_coupons_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_info.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_vip_counpons_response_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_address.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_card_shop.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_header.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_images.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_introduce.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_message.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/chat_detail.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/product_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/third_party_pay_popups.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/freight_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/stepper/stepper.dart';
import 'package:weclubbing_design/widgets/stepper/stepper_theme.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/goods/bindings/goods_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';

/// 商品详情
@GetXRouteGetPage(name: GoodsPageKeys.goodsDetailsPage, binding: GoodsBinding)
class GoodsDetails extends StatefulWidget {
  ///
  const GoodsDetails({Key? key}) : super(key: key);

  @override
  _GoodsDetailsState createState() => _GoodsDetailsState();
}

class _GoodsDetailsState extends State<GoodsDetails> {
  final _goodsController = Get.find<GoodsInfoController>();
  final _addressController = Get.find<AddressController>();
  final _submitController = Get.put(GoodsSubmitController());

  /// 商品ID
  late String _goodsCode;

  /// 商品实体
  final goodsInfo = GetGoodsInfoResponseData().obs;

  /// 商品相关信息
  final goodsData = GoodsInfo().obs;

  /// sku数据
  final specData = <GetGoodsSpecListResponseData>[].obs;

  /// 整理出来的规格数据
  final specMap = <String, Map<String, dynamic>>{}.obs;

  /// 选中的规格
  final chooseSpec = <String, dynamic>{}.obs;

  /// 规格索引
  final specList = [0, 0].obs;

  /// 购买数量
  final buyNum = 1.obs;

  /// 邮费
  final postage = "".obs;

  /// 是否可邮寄
  final logistic = true.obs;

  /// 运费模板
  final postageModel = <dynamic, dynamic>{}.obs;

  final freightInfo = FerightEbtityList().obs;

  /// 优惠券
  final discounts = <GoodsCouponsEntity>[].obs;

  /// vip 优惠券
  final vipDiscount = GoodsVipCounponsResponseEntityEntity().obs;

  @override
  void initState() {
    super.initState();

    /// 商品编号
    _goodsCode = Get.parameters["code"] == null ? "" : Get.parameters["code"]!;
    // _goodsCode = "1635727131463109155";
    // _goodsCode = "1635927104127109997";
    //_goodsCode = "1635727131426104653";
    /// 名片商品
    // _goodsCode = "663726941513107757";

    /*

    if (_goodsCode.isEmpty) {
      DSToast.show(text: "错误的商品Code");
    } else {
      Future.delayed(Duration.zero, () async {
        /// 由于缓存数据转实体类
        GoodsInfo? temp = _goodsController.getGoodsInfoByEventCode(_goodsCode);

        // await _goodsController.getGoodsInfoFromRemote(_goodsCode);

        if (temp == null) {
          temp =
              (await _goodsController.getGoodsInfoFromRemote(_goodsCode)).data;
        } else {
          /// 无论是否本地有缓存，都要调用一次服务器请求以刷新数据
          _goodsController.getGoodsInfoFromRemote(_goodsCode);
        }
        if (temp != null) {
          goodsInfo(temp.goodsInfo);
          specMap(temp.goodsSpecMap);
          specData(temp.goodsSpecList);
          setChooseSpec();
          getCoupons();
        }
        // _goodsController.clearCachedGoodsInfo();
      });

      /// 添加对商品池的数据监听，
      _goodsController.addGoodsInfoMapListener(() {
        if (_goodsController.goodsInfoMap[_goodsCode] != null) {
          goodsInfo(_goodsController.goodsInfoMap[_goodsCode]?.goodsInfo);
          specMap(_goodsController.goodsInfoMap[_goodsCode]?.goodsSpecMap);
          specData(_goodsController.goodsInfoMap[_goodsCode]?.goodsSpecList);
          setChooseSpec();
          getCoupons();
        }
      });

      buyNum.listen((value) {
        final String provinceCode =
            _addressController.customerChooseAddress.provinceCode ?? "";
        _goodsController.calculationPostage(provinceCode, chooseSpec, postage,
            logistic, buyNum.value, postageModel);
        //数量变化也重新请求计算一次
        getCoupons();
      });
    }

     */
  }

  Future<void> getData() async {
    /// 由于缓存数据转实体类
    GoodsInfo? temp = _goodsController.getGoodsInfoByEventCode(_goodsCode);

    if (temp == null) {
      temp = (await _goodsController.getGoodsInfoFromRemote(_goodsCode)).data;
    } else {
      /// 无论是否本地有缓存，都要调用一次服务器请求以刷新数据
      _goodsController.getGoodsInfoFromRemote(_goodsCode);
    }
    if (temp != null) {
      goodsInfo(temp.goodsInfo);
      goodsData(temp);
      specMap(temp.goodsSpecMap);
      specData(temp.goodsSpecList);
      setChooseSpec();

      /// 获取商品运费模板
      if (goodsInfo.value.product?.typeCode == "logistics") {
        _addressController.init().then((value) {
          final provinceCode =
              _addressController.customerChooseAddress.provinceCode ?? "";
          Get.find<FreightController>()
              .getFreightProDetails(goodsInfo.value.productCode ?? "",
                  const JsonEncoder().convert([provinceCode]))
              .then((value) {
            freightInfo(value);

            if (provinceCode.isNotEmpty) {
              _goodsController.calculationPostage(provinceCode, chooseSpec,
                  postage, logistic, buyNum.value, freightInfo.value);
            }
          });
        });

        ///监听地址每次变化
        ever<CustomerAddress>(_addressController.customerAddressObs, (value) {
          final provinceCode = value.provinceCode ?? "";
          Get.find<FreightController>()
              .getFreightProDetails(goodsInfo.value.productCode ?? "",
                  const JsonEncoder().convert([provinceCode]))
              .then((value) {
            freightInfo(value);

            if (provinceCode.isNotEmpty) {
              _goodsController.calculationPostage(provinceCode, chooseSpec,
                  postage, logistic, buyNum.value, freightInfo.value);
            }
          });
        });
      }

      // if (goodsInfo.value.product?.typeCode == "logistics") {
      //   /// 获取商品运费模板
      //   Get.find<FreightController>()
      //       .getFreightDetails(
      //           code: goodsInfo.value.product?.logistictempCode ?? "")
      //       .then((value) {
      //     freightInfo(value);
      //   });
      //
      //   _addressController.init().then((value) {
      //     final provinceCode =
      //         _addressController.customerChooseAddress.provinceCode ?? "";
      //     if (provinceCode.isNotEmpty) {
      //       _goodsController.calculationPostage(provinceCode, chooseSpec,
      //           postage, logistic, buyNum.value, freightInfo.value);
      //     }
      //   });
      // }
      // getCoupons();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DSLoader(
        request: () async {
          if (_goodsCode.isEmpty) {
            return const DSLoaderEvent.error(message: "错误的商品Code");
          }
          await getData();
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  controller: _goodsController.scrollController,
                  slivers: [
                    GoodsHeader(
                      goodsInfo: goodsInfo.value,
                      maxHeight: MediaQuery.of(context).size.width,
                    ),
                    SliverToBoxAdapter(
                      child: DSTouchable(
                          onPress: () {
                            ShareUtil().initFluWx().then((value) {
                              ShareUtil().share();
                            });
                          },
                          child: getGoodsMessage()),
                    ),
                    SliverToBoxAdapter(
                      child: getSku(),
                    ),
                    SliverToBoxAdapter(
                      child: GoodsCardShop(
                        goodsInfo: goodsData.value,
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Container(
                        key: _goodsController.key1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            getGoodsIntroduce(),
                            getGoodsImages(),
                          ],
                        ),
                      ),
                    ),
                    /*
                  SliverToBoxAdapter(
                    child: Container(
                      key: _goodsController.key2,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(
                              10,
                            ),
                            topRight: Radius.circular(10)),
                        color: DSColors.white,
                      ),
                      child: Column(
                        children: [
                          getGoodsAttr(),
                          getAddress(),
                          getRemark(),
                          getPay(),
                          getRecharge(),
                        ],
                      ),
                    ),
                  )

                   */
                  ],
                ),
              ),
              getAction(),
            ],
          );
        },
      ),
    );
  }

  /// 商品信息
  Widget getGoodsMessage() {
    return Obx(() {
      final _goods = goodsInfo.value;
      return GoodsMessage(goods: _goods);
    });
  }

  /// 商品介绍
  Widget getGoodsIntroduce() {
    return Obx(() {
      final _goods = goodsInfo.value;
      return GoodsIntroduce(goods: _goods);
    });
  }

  /// 商品图片
  Widget getGoodsImages() {
    return Obx(() {
      final _goods = goodsInfo.value;
      return GoodsImages(
        goods: _goods,
      );
    });
  }

  /// 收货人
  Widget getAddress() {
    return Obx(() {
      final _goods = goodsInfo.value;
      return GoodsAddress(goods: _goods);
    });
  }

  /// 展示Sku
  Widget getSku() {
    return Obx(() {
      List<Widget> skus = [];
      const max = 4;

      String attrTitle = "";
      for (final temp in specData) {
        if (temp.name != null) {
          if (!attrTitle.contains(temp.name!)) {
            attrTitle += temp.name! + "/";
          }
        }
      }
      if (attrTitle.isNotEmpty) {
        attrTitle = attrTitle.substring(0, attrTitle.length - 1);
      }
      for (final key in specMap.keys) {
        if (skus.length < max) {
          final item = specMap[key];
          final url = item!["url"].toString();
          skus.add(ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: DSImage.network(
              url,
              width: 32,
              height: 32,
              fit: BoxFit.cover,
            ),
          ));
        }
      }

      return DSTouchable(
        onPress: () {
          showAttr(0);
        },
        child: Container(
          margin: const EdgeInsets.only(top: 12),
          padding: const EdgeInsets.all(12),
          color: DSColors.white,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "选择",
                    style: TextStyle(
                      color: DSColors.black6,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            attrTitle,
                            style:
                                TextStyle(color: DSColors.black3, fontSize: 15),
                          ),
                          Icon(
                            Icons.keyboard_arrow_right,
                            size: 15,
                            color: DSColors.black6,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        child: Row(
                          children: [
                            Flexible(
                              child: ClipRect(
                                child: Wrap(
                                  spacing: 4,
                                  clipBehavior: Clip.hardEdge,
                                  children: skus,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              decoration: BoxDecoration(
                                  color: DSColors.color_F8,
                                  borderRadius: BorderRadius.circular(2)),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              child: Text(
                                "共${specData.length}种分类可以选择",
                                style: TextStyle(
                                    color: DSColors.black6, fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )),
                ],
              ),
              if (goodsInfo.value.product?.typeCode == "logistics")
                const SizedBox(height: 12),
              if (goodsInfo.value.product?.typeCode == "logistics" &&
                  freightInfo.value.id != null)
                DSTouchable(
                  onPress: () {
                    Get.toNamed<dynamic>(
                      UserPageKeys.freightInfo,
                      arguments: {"item": freightInfo.value},
                    );
                  },
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            "发货",
                            style: TextStyle(
                              color: DSColors.black6,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            freightInfo.value.sourceAreaName ?? "",
                            style: TextStyle(color: DSColors.black),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Container()),
                          Icon(
                            Icons.keyboard_arrow_right,
                            size: 15,
                            color: DSColors.black6,
                          ),
                        ],
                      ),
                      if (postage.isNotEmpty) const SizedBox(height: 8),
                      if (postage.isNotEmpty)
                        Row(
                          children: [
                            Flexible(
                              child: Text("发至",
                                  style: TextStyle(
                                      color: DSColors.black3, fontSize: 14)),
                            ),
                            const SizedBox(width: 10),
                            Text(
                                "${_addressController.customerAddress.provinceName} ${_addressController.customerAddress.provinceName == _addressController.customerAddress.cityName ? _addressController.customerAddress.areaName : _addressController.customerAddress.cityName}",
                                style: TextStyle(
                                    color: DSColors.black3, fontSize: 14)),
                            const SizedBox(width: 10),
                            Text(
                              logistic.value
                                  ? (double.parse(postage.value)) == 0
                                      ? "免运费"
                                      : "${postage.value}元"
                                  : "无法配送",
                              style: TextStyle(
                                  color: DSColors.black3, fontSize: 14),
                            )
                          ],
                        ),
                    ],
                  ),
                )
            ],
          ),
        ),
      );
    });
  }

  /// 商品规格
  Widget getGoodsAttr() {
    return Obx(() {
      final String url = chooseSpec["url"].toString();
      final String price = ((chooseSpec["price"] as int) / 100).toString();
      final int stock = chooseSpec["stock"] as int;
      String title = specData[0].productSpecs?[specList[0]].value ?? "";
      if (specData.length > 1) {
        title += "-${specData[1].productSpecs?[specList[1]].value ?? ""}";
      }
      // final String damagePrice =
      //     ((chooseSpec["damagePrice"] as int) / 100).toDouble().toString();
      // final String suggestedPriceYuan =
      //     chooseSpec["suggestedPriceYuan"].toString();
      // final String referencePrice = chooseSpec["referencePrice"].toString();
      // final String discountPrice = chooseSpec["discountPrice"].toString();
      // final String bonus = chooseSpec["bonus"].toString();
      // final String managerBonus = chooseSpec["managerBonus"].toString();

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 50,
              child: Row(
                children: [
                  Text(
                    "填写订单",
                    style: TextStyle(
                        fontSize: 15,
                        color: DSColors.black3,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 100,
              child: Row(
                children: [
                  SizedBox(
                    width: 100,
                    height: 100,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(5)),
                      child: Image.network(
                        url,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            "￥$price",
                            style: TextStyle(
                                color: DSColors.color_FF3B30, fontSize: 14),
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Text(
                            "库存 $stock",
                            style:
                                TextStyle(color: DSColors.black9, fontSize: 8),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 2),
                        constraints: const BoxConstraints(minWidth: 50),
                        decoration: BoxDecoration(
                            color: DSColors.color_F2,
                            borderRadius:
                                const BorderRadius.all(Radius.circular(3))),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(title,
                                  style: TextStyle(
                                      color: DSColors.black3, fontSize: 10)),
                            )
                          ],
                        ),
                      )
                    ],
                  ))
                ],
              ),
            ),
            Column(
              children: specData.asMap().keys.map((item) {
                return Container(
                  padding: const EdgeInsets.only(top: 12, bottom: 12),
                  child: Obx(() {
                    return Row(
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 40,
                            child: Text(
                              specData[item].name ?? '',
                              style: TextStyle(
                                  fontSize: 14, color: DSColors.black3),
                            ),
                          ),
                          Expanded(
                            child: Wrap(
                              spacing: 12,
                              runSpacing: 10,
                              children: (specData[item].productSpecs ?? [])
                                  .asMap()
                                  .keys
                                  .map((index) {
                                return DSTagTheme(
                                  data: DSTagThemeData(
                                    titleStyle: TextStyle(
                                        color: index == specList[item]
                                            ? DSColors.primaryColor
                                            : DSColors.black3,
                                        fontSize: 10),
                                    color: index == specList[item]
                                        ? DSColors.primaryColor.withOpacity(0.1)
                                        : DSColors.color_F2,
                                  ),
                                  child: DSTag(
                                    isFold: false,
                                    title: specData[item]
                                        .productSpecs![index]
                                        .value
                                        .toString(),
                                    click: () {
                                      specList[item] = index;
                                      setChooseSpec();
                                    },
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ]);
                  }),
                );
              }).toList(),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "购买数量",
                  style: TextStyle(fontSize: 14, color: DSColors.black3),
                ),
                Container(
                  decoration: BoxDecoration(
                      border: Border.all(color: DSColors.color_E5)),
                  child: DSStepperTheme(
                    data: DSStepperThemeData(
                      labelColor: DSColors.black3,
                      contentWidth: 40,
                      buttonWidth: 30,
                      contentHeight: 30,
                      buttonHeight: 30,
                    ),
                    child: DSStepper(
                      value: buyNum.value,
                      min: 0,
                      max: stock.toDouble(),
                      change: (value) {
                        buyNum(int.parse(value));

                        final String provinceCode = _addressController
                                .customerChooseAddress.provinceCode ??
                            "";
                        _goodsController.calculationPostage(
                            provinceCode,
                            chooseSpec,
                            postage,
                            logistic,
                            buyNum.value,
                            freightInfo.value);
                      },
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      );
    });
  }

  /// 设置选中规格
  void setChooseSpec() {
    String pStr1 = "";
    String pStr2 = "";
    if (specData.isNotEmpty) {
      pStr1 =
          "${specData[0].productSpecs?[specList[0]].specCode ?? ""}=${specData[0].productSpecs?[specList[0]].value ?? ""}";
    }
    if (specData.length > 1) {
      pStr2 =
          "${specData[1].productSpecs?[specList[1]].specCode ?? ""}=${specData[1].productSpecs?[specList[1]].value ?? ""}";
    }

    final String temp1 =
        "${pStr1.isNotEmpty ? pStr1 : ""}${pStr2.isNotEmpty ? ("&$pStr2") : ""}";
    final String temp2 =
        "${pStr2.isNotEmpty ? pStr2 : ""}${pStr1.isNotEmpty ? ("&$pStr1") : ""}";

    if (specMap[temp1] != null) {
      chooseSpec(specMap[temp1]);
    } else if (specMap[temp2] != null) {
      chooseSpec(specMap[temp2]);
    }

    final String provinceCode =
        _addressController.customerChooseAddress.provinceCode ?? "";

    if (goodsInfo.value.product?.typeCode == "logistics") {
      if (freightInfo.value.code != null) {
        if (provinceCode.isNotEmpty) {
          _goodsController.calculationPostage(provinceCode, chooseSpec, postage,
              logistic, buyNum.value, freightInfo.value);
        }
      }
    }
  }

  ///获取优惠券，普通优惠券和vip前后关联，先后关系
  void getCoupons() {
    Future.delayed(Duration.zero, () async {
      discounts(await _submitController.getCoupons(chooseSpec));
      final String provinceCode =
          _addressController.customerChooseAddress.provinceCode ?? "";
      final List<String> couponCodes = [];
      final String code = goodsInfo.value.code ?? "";
      final String productCode = goodsInfo.value.productCode ?? "";
      final String storeCode = goodsInfo.value.storeCode ?? "";
      final int num = buyNum.value;
      final List<String> discountIds = [];
      for (var i = 0; i < discounts.length; i++) {
        final String id = discounts[i].id ?? "";
        if (id != "") {
          discountIds.add(id);
        }
      }
      vipDiscount(await _submitController.getVipCoupons(code, productCode,
          storeCode, chooseSpec, provinceCode, couponCodes, discountIds, num));
    });
  }

  /// 提交订单
  void submitOrder() {
    /// 测试提交支付
    final coupons = discounts;
    final vipCoupons = vipDiscount.value;
    const String memo1 = '留言';

    /// 用户编码
    final userCode =
        Get.parameters["userCode"] == null ? "" : Get.parameters["userCode"]!;
    final buyNum1 = buyNum.value;
    _submitController.submitOrderCheck(
        goodsInfo.value,
        chooseSpec,
        _addressController.customerChooseAddress,
        coupons,
        vipCoupons,
        buyNum1,
        memo1,
        userCode);
  }

  /// 备注
  Widget getRemark() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Text(
            "备注",
            style: TextStyle(color: DSColors.black3, fontSize: 14),
          ),
          const SizedBox(
            width: 12,
          ),
          Expanded(
            child: TextField(
              controller: _goodsController.editingController,
              textAlign: TextAlign.end,
              style: TextStyle(color: DSColors.black3, fontSize: 12),
              decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  hintText: "可填写你对商品的要求(选填)",
                  hintStyle: TextStyle(color: DSColors.color_CC, fontSize: 14),
                  contentPadding: EdgeInsets.zero),
            ),
          )
        ],
      ),
    );
  }

  /// 支付相关
  Widget getPay() {
    return Obx(() {
      final String total =
          (((chooseSpec["price"] as int) / 100) * buyNum.value).toString();
      final int finishTime = goodsInfo.value.product?.autoFinishTime ?? 0;
      return Container(
        padding: const EdgeInsets.only(left: 12, right: 12),
        child: Column(
          children: [
            // Container(
            //   height: 45,
            //   decoration: BoxDecoration(
            //     border: Border(
            //       bottom: BorderSide(
            //         color: DSColors.color_E5,
            //       ),
            //     ),
            //   ),
            //   child: Row(
            //     children: [
            //       Expanded(
            //           child: Text(
            //         data: "支付方式",
            //         style: TextStyle(fontSize: 14, color: DSColors.black),
            //       )),
            //       DSIcon(
            //         icon: DSIcons.wechat,
            //         color: DSColors.green,
            //         size: 20,
            //       ),
            //       const SizedBox(
            //         width: 8,
            //       ),
            //       Text(
            //         data: "微信支付",
            //         style: TextStyle(fontSize: 14, color: DSColors.black),
            //       ),
            //       Icon(
            //         Icons.keyboard_arrow_right,
            //         size: 20,
            //         color: DSColors.black6,
            //       )
            //     ],
            //   ),
            // ),
            const ThirdPartyPayPopups(), // 韦斌 修改日期: 2021.10.18 17:32
            getKeyValue("核销截止时间", "$finishTime天内", DSColors.black3,
                DSColors.black9, 14, 14),
            getKeyValue(
                "商品总价", "￥950.00", DSColors.black3, DSColors.black9, 14, 14),
            Obx(() {
              return getKeyValue("物流计费", "￥${postage.value}", DSColors.black3,
                  DSColors.black9, 14, 14);
            }),
            Container(
              height: 45,
              decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: DSColors.color_E5))),
              child: Row(
                children: [
                  Expanded(
                      child: Text(
                    "使用券",
                    style: TextStyle(fontSize: 14, color: DSColors.black),
                  )),
                  const SizedBox(
                    width: 8,
                  ),
                  Obx(() {
                    return Text(
                      vipDiscount.value.couponPriceYuan != "" &&
                              vipDiscount.value.couponPriceYuan != null
                          ? vipDiscount.value.couponPriceYuan!
                          : '暂无符合条件的优惠券',
                      style: TextStyle(fontSize: 14, color: DSColors.red),
                    );
                  }),
                  Icon(
                    Icons.keyboard_arrow_right,
                    size: 18,
                    color: DSColors.black6,
                  )
                ],
              ),
            ),
            getKeyValue(
                "订单总价", "￥$total", DSColors.black3, DSColors.red, 14, 14,
                isWeight: true),
          ],
        ),
      );
    });
  }

  /// 会员充值
  Widget getRecharge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border(
            top: BorderSide(color: DSColors.color_F8, width: 10),
            bottom: BorderSide(color: DSColors.color_F8, width: 10)),
      ),
      height: 76,
      child: Row(
        children: [
          Icon(
            Icons.check_circle,
            color: DSColors.primaryColor,
            size: 20,
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
            child: Text(
              "使用会员卡预充值抵扣",
              style: TextStyle(color: DSColors.black3, fontSize: 14),
            ),
          ),
          DSTouchable(
            onPress: () {
              // Get.put(PayController()).paySubmit(
              //   selectType: "third",
              // );

              final _payController = Get.find<PayController>();
              _payController.paySubmit(
                  model: ProductRequest(
                    orderCode: _payController.testInputController.value.text,
                    // orderCode: "",
                  ),
                  type: BuyType.product,
                  callBack: (value) {
                    print('print 14:55: ${value}');
                  });
              // SmsPopup.show(result: (value) {}, data: SmsPopupModel());
            },
            child: Container(
              width: 56,
              height: 24,
              decoration: BoxDecoration(
                border: Border.all(
                  color: DSColors.primaryColor,
                ),
                borderRadius: const BorderRadius.all(Radius.circular(12)),
              ),
              child: Center(
                child: Text(
                  "充值",
                  style: TextStyle(color: DSColors.primaryColor, fontSize: 14),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  ///
  Widget getKeyValue(String title, String value, Color left, Color right,
      double leftSize, double rightSize,
      {bool isWeight = false}) {
    return SizedBox(
      height: 35,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                fontSize: leftSize,
                color: left,
                fontWeight: isWeight ? FontWeight.bold : FontWeight.normal),
          ),
          Text(
            value,
            style: TextStyle(fontSize: rightSize, color: right),
          ),
        ],
      ),
    );
  }

  /// 操作
  Widget getAction() {
    return Container(
      color: DSColors.white,
      padding: EdgeInsets.only(
          left: 12,
          right: 12,
          top: 12,
          bottom: MediaQueryData.fromWindow(window).padding.bottom == 0
              ? 24
              : (MediaQueryData.fromWindow(window).padding.bottom + 12)),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSTouchable(
                  onPress: () {
                    final String? code = goodsInfo.value.merchant?.code;
                    if (code == null) {
                      return;
                    }
                    Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
                        arguments: code);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DSIcon(
                        icon: Iconfont.iconCompany,
                        color: DSColors.black3,
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        "企业",
                        style: TextStyle(color: DSColors.black3, fontSize: 12),
                      )
                    ],
                  ),
                ),
                DSTouchable(
                  onPress: () {
                    final String? code = goodsInfo.value.merchant?.code;
                    if (code == null) {
                      return;
                    }
                    if (Get.find<UserController>().userInfo.id == null) {
                      Get.toNamed<dynamic>(SignPageKeys.signIn);
                      return;
                    }
                    Get.toNamed<void>(
                      IMPageKeys.imChatDetail,
                      arguments: IMChatDetailPageProps(
                        id: goodsInfo.value.merchant!.id!,
                        type: EMConversationType.GroupChat,
                      ),
                    );
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DSIcon(
                        icon: Iconfont.iconContact,
                        color: DSColors.black3,
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        "联系",
                        style: TextStyle(color: DSColors.black3, fontSize: 12),
                      )
                    ],
                  ),
                ),
                DSTouchable(
                  onPress: () {
                    _goodsController.collection(_goodsCode);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DSIcon(
                        icon: Iconfont.iconCollect,
                        color: DSColors.black3,
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        "收藏",
                        style: TextStyle(color: DSColors.black3, fontSize: 12),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          // SizedBox(width: 37,),
          Expanded(child: Container()),
          Expanded(
              flex: 3,
              child: SizedBox(
                height: 36,
                child: Row(
                  children: [
                    Expanded(
                      child: DSTouchable(
                        onPress: () {
                          if (goodsInfo.value.code != null) {
                            showAttr(0);
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(18),
                                bottomLeft: Radius.circular(18)),
                            color: DSColors.primaryColor.withOpacity(0.5),
                          ),
                          child: Center(
                            child: Text(
                              "加入购物车",
                              style: TextStyle(
                                  color: DSColors.white, fontSize: 13),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: DSTouchable(
                        onPress: () {
                          if (goodsInfo.value.code != null) {
                            showAttr(1);
                          }
                          /*
                          Get.toNamed<dynamic>(GoodsPageKeys.submitOrder,
                              arguments: {
                                "goodsInfo": goodsInfo.value,
                                "specData": specData,
                                "specMap": specMap,
                              });

                           */
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(18),
                                bottomRight: Radius.circular(18)),
                            color: DSColors.primaryColor,
                          ),
                          child: Center(
                            child: Text(
                              "立即购买",
                              style: TextStyle(
                                  color: DSColors.white, fontSize: 13),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ))
        ],
      ),
    );
    /*
    return Obx(() {
      if (_goodsController.isEnd) {
        return DSTouchable(
          onPress: () {
            ///Get.toNamed<dynamic>(OrderPageKeys.orderList);
            submitOrder();
          },
          child: Container(
            height: 40,
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(18)),
                color: DSColors.primaryColor),
            margin: EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: MediaQuery.of(context).padding.bottom),
            child: Center(
              child: Text(
                 "立即支付",
                style: TextStyle(color: DSColors.white, fontSize: 16),
              ),
            ),
          ),
        );
      } else {
      }
    });

     */
  }

  /// 弹出规格窗 0,购物车，1立即购买
  void showAttr(int type) {
    final Widget content = Obx(() {
      final String url = chooseSpec["url"].toString();
      final String price = ((chooseSpec["price"] as int) / 100).toString();
      final int stock = chooseSpec["stock"] as int;
      final String title = specData[0].productSpecs?[specList[0]].value ?? "";
      // final String damagePrice =
      //     ((chooseSpec["damagePrice"] as int) / 100).toDouble().toString();
      // final String suggestedPriceYuan =
      //     chooseSpec["suggestedPriceYuan"].toString();
      // final String referencePrice = chooseSpec["referencePrice"].toString();
      // final String discountPrice = chooseSpec["discountPrice"].toString();
      // final String bonus = chooseSpec["bonus"].toString();
      // final String managerBonus = chooseSpec["managerBonus"].toString();

      return Container(
        height: MediaQuery.of(context).size.height * 0.6,
        width: MediaQuery.of(context).size.width,
        color: Colors.transparent,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
              color: DSColors.white,
              child: IntrinsicHeight(
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(5)),
                      child: Image.network(
                        url,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "￥",
                                      style: TextStyle(
                                          color: DSColors.color_FF6300,
                                          fontSize: 13),
                                    ),
                                    Text(
                                      price,
                                      style: TextStyle(
                                          color: DSColors.color_FF6300,
                                          fontSize: 20),
                                    )
                                  ],
                                ),
                              ),
                              DSTouchable(
                                onPress: () {
                                  Navigator.pop(context);
                                },
                                child: Text(
                                  "取消",
                                  style: TextStyle(
                                      color: DSColors.black6, fontSize: 15),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "库存$stock",
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 12),
                          ),
                          Expanded(child: Container()),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 2, horizontal: 4),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(2),
                                color: DSColors.color_F8),
                            child: Text(
                              title,
                              style: TextStyle(
                                  color: DSColors.black3, fontSize: 10),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                color: DSColors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Column(
                        children: specData.asMap().keys.map((item) {
                          return Container(
                            padding: const EdgeInsets.only(top: 12, bottom: 12),
                            child: Obx(() {
                              return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 40,
                                      child: Text(
                                        specData[item].name ?? '',
                                        style: TextStyle(
                                            fontSize: 14,
                                            color: DSColors.black3),
                                      ),
                                    ),
                                    Expanded(
                                      child: Wrap(
                                        spacing: 12,
                                        runSpacing: 10,
                                        children:
                                            (specData[item].productSpecs ?? [])
                                                .asMap()
                                                .keys
                                                .map((index) {
                                          return DSTagTheme(
                                            data: DSTagThemeData(
                                              titleStyle: TextStyle(
                                                  color: index == specList[item]
                                                      ? DSColors.primaryColor
                                                      : DSColors.black3,
                                                  fontSize: 10),
                                              color: index == specList[item]
                                                  ? DSColors.primaryColor
                                                      .withOpacity(0.1)
                                                  : DSColors.color_F2,
                                            ),
                                            child: DSTag(
                                              isFold: false,
                                              title: specData[item]
                                                  .productSpecs![index]
                                                  .value
                                                  .toString(),
                                              click: () {
                                                specList[item] = index;
                                                setChooseSpec();
                                              },
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  ]);
                            }),
                          );
                        }).toList(),
                      ),
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: DSColors.color_F8,
                            ),
                            bottom: BorderSide(
                              color: DSColors.color_F8,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "购买数量",
                              style: TextStyle(
                                  fontSize: 18,
                                  color: DSColors.black,
                                  fontWeight: FontWeight.bold),
                            ),
                            DSStepperTheme(
                              data: DSStepperThemeData(
                                contentHeight: 25,
                                contentWidth: 40,
                              ),
                              child: DSStepper(
                                value: buyNum.value,
                                min: 0,
                                max: stock.toDouble(),
                                change: (value) {
                                  buyNum(int.parse(value));

                                  final String provinceCode = _addressController
                                          .customerChooseAddress.provinceCode ??
                                      "";
                                  _goodsController.calculationPostage(
                                      provinceCode,
                                      chooseSpec,
                                      postage,
                                      logistic,
                                      buyNum.value,
                                      freightInfo.value);
                                },
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 8,
                  bottom: 12 +
                      (MediaQueryData.fromWindow(window).padding.bottom == 0
                          ? 12
                          : MediaQueryData.fromWindow(window).padding.bottom)),
              decoration: BoxDecoration(color: DSColors.white, boxShadow: [
                BoxShadow(
                    color: DSColors.black.withOpacity(0.1),
                    offset: const Offset(0.0, 1),
                    blurRadius: 10.0,
                    spreadRadius: 1.0)
              ]),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Row(
                  children: [
                    Expanded(
                      child: DSTouchable(
                        onPress: () {
                          _goodsController
                              .addShoppingCart(
                                  _goodsCode,
                                  chooseSpec["properties"].toString(),
                                  chooseSpec["onshelfCode"].toString(),
                                  buyNum.value)
                              .then((value) {
                            if (value) {
                              Navigator.pop(context);
                            }
                          });
                        },
                        child: Container(
                          height: 44,
                          decoration: BoxDecoration(
                            color: DSColors.primaryColor.withOpacity(0.6),
                          ),
                          child: Center(
                            child: Text(
                              "加入购物车",
                              style: TextStyle(
                                  fontSize: 14, color: DSColors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: DSTouchable(
                        onPress: () {
                          Get.toNamed<dynamic>(GoodsPageKeys.submitOrder,
                              arguments: {
                                "goodsInfo": goodsInfo.value,
                                "specData": specData,
                                "specMap": specMap,
                                "chooseSpec": chooseSpec
                              });
                        },
                        child: Container(
                          height: 44,
                          decoration: BoxDecoration(
                            color: DSColors.primaryColor,
                          ),
                          child: Center(
                            child: Text(
                              "立即购买",
                              style: TextStyle(
                                  fontSize: 14, color: DSColors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });

    showMaterialModalBottomSheet<dynamic>(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (BuildContext context) {
          return content;
        });
  }
}
