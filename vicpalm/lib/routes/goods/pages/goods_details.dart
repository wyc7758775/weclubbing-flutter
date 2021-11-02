import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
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
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_header.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_images.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_introduce.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_message.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_skeleton.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/product_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/third_party_pay_popups.dart';
// import 'package:com_weclubbing_vicpalm/routes/third_party_pay/page/third_party_pay_popups.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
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

  final goodsInfo = GetGoodsInfoResponseData().obs;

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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (goodsInfo.value.code == null) {
                return GoodsSkeleton(
                  goodsCode: _goodsCode,
                );
              }

              return CustomScrollView(
                controller: _goodsController.scrollController,
                slivers: [
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: GoodsHeader(
                        minHeight: MediaQuery.of(context).padding.top + 50,
                        maxHeight: MediaQuery.of(context).size.width,
                        goodsCode: _goodsCode),
                  ),
                  SliverToBoxAdapter(
                    child: getGoodsMessage(),
                  ),
                  SliverToBoxAdapter(
                    child: Container(
                      key: _goodsController.key1,
                      color: DSColors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          getGoodsIntroduce(),
                          getGoodsImages(),
                        ],
                      ),
                    ),
                  ),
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
                ],
              );
            }),
          ),
          getAction(),
        ],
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
                  DSText(
                    data: "填写订单",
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
                          DSText(
                            data: "￥$price",
                            style: TextStyle(
                                color: DSColors.color_FF3B30, fontSize: 14),
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          DSText(
                            data: "库存 $stock",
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
                              child: DSText(
                                  data: title,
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 40,
                            child: DSText(
                              data: specData[item].name,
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
                DSText(
                  data: "购买数量",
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
                            postageModel);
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

    _goodsController
        .getPostage(goodsInfo.value.productCode!, provinceCode, postageModel)
        .then((value) {
      _goodsController.calculationPostage(provinceCode, chooseSpec, postage,
          logistic, buyNum.value, postageModel);
    });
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
    final coupons = discounts.value;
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
          DSText(
            data: "备注",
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
            //           child: DSText(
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
            //       DSText(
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
                      child: DSText(
                    data: "使用券",
                    style: TextStyle(fontSize: 14, color: DSColors.black),
                  )),
                  const SizedBox(
                    width: 8,
                  ),
                  Obx(() {
                    return DSText(
                      data: vipDiscount.value.couponPriceYuan != "" &&
                              vipDiscount.value.couponPriceYuan != null
                          ? vipDiscount.value.couponPriceYuan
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
            child: DSText(
              data: "使用会员卡预充值抵扣",
              style: TextStyle(color: DSColors.black3, fontSize: 14),
            ),
          ),
          DSTouchable(
            onPress: () {
              // Get.put(PayController()).paySubmit(
              //   selectType: "third",
              // );
              Get.put(PayController()).paySubmit(
                  model: ProductRequest(
                    orderCode:
                        Get.put(PayController()).testInputController.value.text,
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
                child: DSText(
                  data: "充值",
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
          DSText(
            data: title,
            style: TextStyle(
                fontSize: leftSize,
                color: left,
                fontWeight: isWeight ? FontWeight.bold : FontWeight.normal),
          ),
          DSText(
            data: value,
            style: TextStyle(fontSize: rightSize, color: right),
          ),
        ],
      ),
    );
  }

  /// 操作
  Widget getAction() {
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
              child: DSText(
                data: "立即支付",
                style: TextStyle(color: DSColors.white, fontSize: 16),
              ),
            ),
          ),
        );
      } else {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin:
              EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          height: 48,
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
                            color: DSColors.color_9E,
                          ),
                          const SizedBox(
                            height: 2,
                          ),
                          DSText(
                            data: "企业",
                            style: TextStyle(
                                color: DSColors.color_9E, fontSize: 10),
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
                        Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
                            arguments: code);
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DSIcon(
                            icon: Iconfont.iconContact,
                            color: DSColors.color_9E,
                          ),
                          const SizedBox(
                            height: 2,
                          ),
                          DSText(
                            data: "联系",
                            style: TextStyle(
                                color: DSColors.color_9E, fontSize: 10),
                          )
                        ],
                      ),
                    ),
                    DSTouchable(
                      onPress: () {
                        // _goodsController.collection(_goodsCode);
                        Get.toNamed<dynamic>(GoodsPageKeys.submitOrder,
                            arguments: {
                              "goodsInfo": goodsInfo.value,
                              "specData": specData,
                              "specMap": specMap,
                            });
                      },
                      onLongPress: () {
                        Get.toNamed<dynamic>(GoodsPageKeys.paySuccess);
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DSIcon(
                            icon: Iconfont.iconCollect,
                            color: DSColors.color_9E,
                          ),
                          const SizedBox(
                            height: 2,
                          ),
                          DSText(
                            data: "收藏",
                            style: TextStyle(
                                color: DSColors.color_9E, fontSize: 10),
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
                                showAttr();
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
                                child: DSText(
                                  data: "加入购物车",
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
                                Get.toNamed<dynamic>(OrderPageKeys.orderList);
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(18),
                                    bottomRight: Radius.circular(18)),
                                color: DSColors.primaryColor,
                              ),
                              child: Center(
                                child: DSText(
                                  data: "立即购买",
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
      }
    });
  }

  /// 弹出购物车
  void showAttr() {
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
            SizedBox(
              height: 100,
              child: Stack(
                children: [
                  Container(
                    height: 80,
                    margin: const EdgeInsets.only(top: 20),
                    padding: const EdgeInsets.only(left: 128, right: 16),
                    decoration: BoxDecoration(
                      color: DSColors.white,
                      borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(12),
                          topLeft: Radius.circular(12)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: DSText(
                                data: "￥$price",
                                style: TextStyle(
                                    color: DSColors.color_FF6300, fontSize: 14),
                              ),
                            ),
                            DSTouchable(
                              onPress: () {
                                Navigator.pop(context);
                              },
                              child: Icon(
                                Icons.close,
                                size: 25,
                                color: DSColors.black3,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        DSText(
                          data: "库存$stock",
                          style: TextStyle(color: DSColors.black6, fontSize: 8),
                        ),
                        const SizedBox(
                          height: 3,
                        ),
                        DSText(
                          data: title,
                          style: TextStyle(color: DSColors.black, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                      left: 16,
                      top: 0,
                      child: SizedBox(
                        width: 100,
                        height: 100,
                        child: ClipRRect(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(5)),
                          child: Image.network(
                            url,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ))
                ],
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
                                      child: DSText(
                                        data: specData[item].name,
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
                            DSText(
                              data: "购买数量",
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
                                      postageModel);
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
                  top: 10,
                  left: 12,
                  right: 12,
                  bottom: MediaQuery.of(context).padding.bottom),
              decoration: BoxDecoration(
                border:
                    Border(top: BorderSide(width: 8, color: DSColors.color_E5)),
                color: DSColors.white,
              ),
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
                  height: 50,
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius: const BorderRadius.all(Radius.circular(6)),
                  ),
                  child: Center(
                    child: DSText(
                      data: "加入购物车",
                      style: TextStyle(fontSize: 14, color: DSColors.white),
                    ),
                  ),
                ),
              ),
            )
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
