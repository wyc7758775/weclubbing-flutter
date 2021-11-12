import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/bindings/submit_order_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_submit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_spec_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_coupons_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_vip_counpons_response_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_address.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/goods_skeleton.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/product_request.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/third_party_pay_popups.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/freight_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/stepper/stepper.dart';
import 'package:weclubbing_design/widgets/stepper/stepper_theme.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/goods/bindings/submit_order_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

///  提交订单页
@GetXRouteGetPage(
  name: GoodsPageKeys.submitOrder,
  binding: SubmitOrderBindings,
  middlewares: [MustSignIn],
)
class SubmitOrder extends StatefulWidget {
  ///
  const SubmitOrder({Key? key}) : super(key: key);

  @override
  _SubmitOrderState createState() => _SubmitOrderState();
}

class _SubmitOrderState extends State<SubmitOrder> {
  final _goodsController = Get.find<GoodsInfoController>();
  final _addressController = Get.find<AddressController>();
  final _submitController = Get.find<GoodsSubmitController>();

  ///
  final nameController = TextEditingController();

  ///
  final phoneController = TextEditingController();

  /// 商品ID
  late String _goodsCode;

  ///  商品详情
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
  final postage = "0".obs;

  /// 是否可邮寄
  final logistic = true.obs;

  /// 运费模板
  final postageModel = FerightEbtityList().obs;

  /// 标签
  final addressTypeStr = "".obs;

  /// 选中会员预测值
  final chooseVip = false.obs;

  /// 优惠券
  final discounts = <GoodsCouponsEntity>[].obs;

  /// vip 优惠券
  final vipDiscount = GoodsVipCounponsResponseEntityEntity().obs;

  @override
  void initState() {
    super.initState();
    // 页面传参
    goodsInfo(Get.arguments["goodsInfo"] as GetGoodsInfoResponseData);
    specData(Get.arguments["specData"] as List<GetGoodsSpecListResponseData>);
    specMap(Get.arguments["specMap"] as Map<String, Map<String, dynamic>>);
    setChooseSpec();
    _goodsCode = goodsInfo.value.code ?? '';
    getCoupons([]);
    if (goodsInfo.value.product?.typeCode != null) {
      switch (goodsInfo.value.product?.typeCode) {
        case "service":
          addressTypeStr("到店商品");
          break;
        case "logistics":
          addressTypeStr("物流商品");
          if (goodsInfo.value.addressType == "user") {
            addressTypeStr("物流商品");
          } else if (goodsInfo.value.addressType == "merchant") {
            addressTypeStr("到店商品");
          }
          break;
        case "virtual":
          addressTypeStr("虚拟商品");
          break;
        case "deposit":
          addressTypeStr("定金");
          break;
        case "estate":
          addressTypeStr("定金商品");
          break;
      }
    }

    nameController.text =
        _addressController.customerChooseAddress.linkman ?? "";
    phoneController.text = _addressController.customerChooseAddress.phone ?? "";

    final String provinceCode =
        _addressController.customerChooseAddress.provinceCode ?? "";

    /// 添加对商品池的数据监听，
    _goodsController.addGoodsInfoMapListener(() {
      if (_goodsController.goodsInfoMap[_goodsCode] != null) {
        goodsInfo(_goodsController.goodsInfoMap[_goodsCode]?.goodsInfo);
        specMap(_goodsController.goodsInfoMap[_goodsCode]?.goodsSpecMap);
        specData(_goodsController.goodsInfoMap[_goodsCode]?.goodsSpecList);
        setChooseSpec();
      }
    });

    /// 获取商品运费模板
    if (goodsInfo.value.product?.typeCode == "logistics") {
      _addressController.init().then((value) {
        final provinceCode =
            _addressController.customerChooseAddress.provinceCode ?? "";
        Get.find<FreightController>()
            .getFreightProDetails(goodsInfo.value.productCode ?? "",
                const JsonEncoder().convert([provinceCode]))
            .then((value) {
          postageModel(value);

          if (provinceCode.isNotEmpty) {
            _goodsController.calculationPostage(provinceCode, chooseSpec,
                postage, logistic, buyNum.value, postageModel.value);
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
          postageModel(value);

          if (provinceCode.isNotEmpty) {
            _goodsController.calculationPostage(provinceCode, chooseSpec,
                postage, logistic, buyNum.value, postageModel.value);
          }
        });
      });
    }

    buyNum.listen((value) {
      final String provinceCode =
          _addressController.customerChooseAddress.provinceCode ?? "";
      _goodsController.calculationPostage(provinceCode, chooseSpec, postage,
          logistic, buyNum.value, postageModel.value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: '填写订单',
        body: SingleChildScrollView(
          child: Column(
            children: [
              Obx(() {
                if (goodsInfo.value.code == null) {
                  return GoodsSkeleton(
                    goodsCode: _goodsCode,
                  );
                }
                return Column(
                  children: [
                    getGoodsAttr(),
                    if (addressTypeStr.value == "物流商品") getAddress(),
                    if (addressTypeStr.value == "定金商品" ||
                        addressTypeStr.value == "定金" ||
                        addressTypeStr.value == "虚拟商品")
                      Container(
                        color: DSColors.white,
                        padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
                        child: Column(
                          children: [
                            addItem("姓名", nameController),
                            addItem(
                                "手机号", phoneController, TextInputType.phone),
                            const SizedBox(height: 12),
                          ],
                        ),
                      ),
                    getReturn(),
                    getRemark(),
                    Container(color: DSColors.white, height: 12),
                    getPay(),
                    if (addressTypeStr.value != "物流商品") getHint(context),
                    if (goodsInfo.value.isVipStore == "1" &&
                        goodsInfo.value.currentUserIsEventStoreVip == "1")
                      getRecharge(),
                  ],
                );
              }),
              getAction(),
            ],
          ),
        ));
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
      return Container(
        padding: const EdgeInsets.only(left: 12),
        margin: const EdgeInsets.only(top: 12),
        color: DSColors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                                color: DSColors.color_FF3B30,
                                fontSize: 13,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          DSText(
                            data: "库存 $stock",
                            style:
                                TextStyle(color: DSColors.black9, fontSize: 12),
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
                          mainAxisAlignment: MainAxisAlignment.center,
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

            /// 2021-11-09，莫诗华修改，产品说，下单页不可选规格了，上一页传进来的,所以注释掉了
            /*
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

             */
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSText(
                  data: "购买数量",
                  style: TextStyle(fontSize: 14, color: DSColors.black3),
                ),
                Container(
                  margin: const EdgeInsets.only(right: 12),
                  child: DSStepperTheme(
                    data: DSStepperThemeData(
                      labelColor: DSColors.main_color_blue,
                      contentWidth: 40,
                      buttonWidth: 30,
                      contentHeight: 30,
                      buttonHeight: 30,
                    ),
                    child: DSStepper(
                      value: buyNum.value,
                      min: 1,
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
                            postageModel.value);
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
      if (postageModel.value.code != null) {
        if (provinceCode.isNotEmpty) {
          _goodsController.calculationPostage(provinceCode, chooseSpec, postage,
              logistic, buyNum.value, postageModel.value);
        }
      }
    }
  }

  /// 退款
  Widget getReturn() {
    /// 是否支持退货
    var _returnAble = "";

    /// 违约金
    var _penalty = "";

    _returnAble = goodsInfo.value.product?.returnAble == 1 ? "支持退货" : "不可退货";
    if (goodsInfo.value.product?.typeCode == "deposit" &&
        goodsInfo.value.product?.returnAble == 1) {
      _penalty = "违约金：¥${(chooseSpec['damagePrice'] as int) / 100}";
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      color: DSColors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(_returnAble, style: title1),
          if (_penalty.isNotEmpty)
            Text(
              _penalty,
              style: TextStyle(color: DSColors.color_FF3B30, fontSize: 12),
            ),
        ],
      ),
    );
  }

  /// 备注
  Widget getRemark() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      color: DSColors.white,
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
                  hintStyle: TextStyle(color: DSColors.black9, fontSize: 14),
                  contentPadding: EdgeInsets.zero),
            ),
          )
        ],
      ),
    );
  }

  /// 支付相关
  Widget getPay() {
    var zeKou = 0.00;
    if (discounts.isNotEmpty) {
      for (var list in discounts) {
        var num = 1;
        if (list.operation == "add") {
          num = 1;
        } else if (list.operation == "add_and_multiply") {
          num = buyNum.value;
        }
        // value非空  空的肯定是接口问题
        zeKou = zeKou + list.value! * num;
      }
      zeKou = zeKou / 100;
    }
    var vipZekou = 0.00;
    if (vipDiscount.value.couponPriceYuan != null &&
        vipDiscount.value.couponPriceYuan != "") {
      vipZekou = double.parse(vipDiscount.value.couponPriceYuan!);
    }
    return Obx(() {
      final String total =
          (((chooseSpec["price"] as int) / 100) * buyNum.value).toString();
      final int finishTime = goodsInfo.value.product?.autoFinishTime ?? 0;
      return Container(
        padding: const EdgeInsets.only(left: 12, right: 12),
        color: DSColors.white,
        child: Column(
          children: [
            const ThirdPartyPayPopups(), // 韦斌 修改日期: 2021.10.18 17:32
            if (addressTypeStr.value == "到店商品")
              getKeyValue("核销截止时间", "$finishTime天内", DSColors.black3,
                  DSColors.black9, 14, 14),
            getKeyValue("商品总价", "￥$total" "0", DSColors.black3, DSColors.black9,
                14, 14),
            getKeyValue("商品折扣", "-￥$zeKou" "0", DSColors.black3,
                DSColors.black9, 14, 14),
            if (addressTypeStr.value == "物流商品")
              Obx(() {
                return getKeyValue(
                    "物流计费",
                    "￥${double.parse(postage.value) / 100}0",
                    DSColors.black3,
                    DSColors.black9,
                    14,
                    14);
              }),
            SizedBox(
              height: 45,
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
                    if (vipDiscount.value.couponPriceYuan != "" &&
                        vipDiscount.value.couponPriceYuan != null) {
                      final price = vipDiscount.value.couponPrice ?? 0;
                      final priceYuan =
                          vipDiscount.value.couponPriceYuan ?? "0";

                      if (price == 0) {
                        return DSTouchable(
                            onPress: () {
                              Get.toNamed<dynamic>(
                                  MemberCardManagerKeys.ticketListPage,
                                  parameters: {
                                    "select": "true",
                                    "id": "0",
                                    "storeCode":
                                        goodsInfo.value.merchant?.code ?? "",
                                    "price": total,
                                    "sku": "true",
                                    "eventCode": goodsInfo.value.code ?? '',
                                    "onshelfCode":
                                        chooseSpec["onshelfCode"] as String,
                                    "properties":
                                        chooseSpec["properties"] as String,
                                    "productCode":
                                        goodsInfo.value.productCode ?? "",
                                    "number": buyNum.value.toString(),
                                    "provinceCode": _addressController
                                            .customerAddress.provinceCode ??
                                        ""
                                  }, arguments: (dynamic v) {
                                ///刷新优惠券
                                if (v != null &&
                                    v.code != null &&
                                    v.code != "") {
                                  final code = v.code as String;
                                  final list = <String>[];
                                  list.add(code);
                                  getCoupons(list);
                                }
                              });
                            },
                            child: DSImage.asset(
                              'assets/images/allow_coupon@3x.png',
                              height: 24,
                              width: 86,
                            ));
                      } else {
                        return DSTouchable(
                            onPress: () {
                              Get.toNamed<dynamic>(
                                  MemberCardManagerKeys.ticketListPage,
                                  parameters: {
                                    "select": "true",
                                    "id": "0",
                                    "storeCode":
                                        goodsInfo.value.merchant?.code ?? "",
                                    "price": total,
                                    "sku": "true",
                                    "eventCode": goodsInfo.value.code ?? '',
                                    "onshelfCode":
                                        chooseSpec["onshelfCode"] as String,
                                    "properties":
                                        chooseSpec["properties"] as String,
                                    "productCode":
                                        goodsInfo.value.productCode ?? "",
                                    "number": buyNum.value.toString(),
                                    "provinceCode": _addressController
                                            .customerAddress.provinceCode ??
                                        ""
                                  }, arguments: (dynamic v) {
                                ///刷新优惠券
                                if (v != null &&
                                    v.code != null &&
                                    v.code != "") {
                                  final code = v.code as String;
                                  final list = <String>[];
                                  list.add(code);
                                  getCoupons(list);
                                }
                              });
                            },
                            child: Text("-￥$priceYuan",
                                style: TextStyle(
                                    fontSize: 14, color: DSColors.black9)));
                      }
                    } else {
                      return Text('暂无符合条件的优惠券',
                          style: TextStyle(fontSize: 14, color: DSColors.red));
                    }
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
                "订单总价",
                "￥${(((chooseSpec["price"] as int) / 100) * buyNum.value) - zeKou - vipZekou + (double.parse(postage.value) / 100)}",
                DSColors.black3,
                DSColors.red,
                16,
                16,
                isWeight: true),
          ],
        ),
      );
    });
  }

  ///  地址提示  Settle in
  Widget getHint(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12, bottom: 12),
      padding: const EdgeInsets.all(12),
      color: DSColors.white,
      child: Text(
        "您本次购买的商品不需要填写收货地址，请仔细确定每个"
        "商品所需的购买信息，如姓名、手机号码等。",
        style: context.t14.copyWith(color: context.color_858c96),
      ),
    );
  }

  /// 会员充值
  Widget getRecharge() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
      margin: const EdgeInsets.fromLTRB(0, 12, 0, 19),
      decoration: BoxDecoration(
        border: Border(
            top: BorderSide(color: DSColors.color_F8, width: 10),
            bottom: BorderSide(color: DSColors.color_F8, width: 10)),
        color: DSColors.white,
      ),
      height: 56,
      child: Row(
        children: [
          SizedBox(
            width: 200,
            child: Obx(
              () => DSCheckbox(
                value: chooseVip.value,
                padding: EdgeInsets.zero,
                title: DSText(
                  data: "使用会员卡预充值抵扣",
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                ),
                onChanged: (v) {
                  bool useBalance = false;
                  if (goodsInfo.value.currentUserIsEventStoreVip != null &&
                      goodsInfo.value.allowCoupon != null &&
                      goodsInfo.value.currentUserIsEventStoreVip == "1" &&
                      goodsInfo.value.allowCoupon != "0") {
                    useBalance = true;
                  }
                  if (useBalance) {
                    chooseVip(v);
                  } else {
                    DSToast.show(text: '会员充值券不可用');
                  }
                },
              ),
            ),
          ),
          Expanded(child: Container()),
          Obx(() {
            final price = vipDiscount.value.allowDeductionBalance;
            final priceYuan = vipDiscount.value.allowDeductionBalanceYuan;
            bool useBalance = false;
            if (goodsInfo.value.currentUserIsEventStoreVip != null &&
                goodsInfo.value.allowCoupon != null &&
                goodsInfo.value.currentUserIsEventStoreVip == "1" &&
                goodsInfo.value.allowCoupon != "0") {
              useBalance = true;
            }
            if (!useBalance || price == null || price == 0) {
              return DSTouchable(
                onPress: () {
                  // Get.put(PayController()).paySubmit(
                  //   selectType: "third",
                  // );
                  Get.put(PayController()).paySubmit(
                      model: ProductRequest(
                        orderCode: Get.put(PayController())
                            .testInputController
                            .value
                            .text,
                        // orderCode: "",
                      ),
                      type: BuyType.product,
                      callBack: (value) {
                        // print('print 14:55: $value');
                      });
                  // SmsPopup.show(result: (value) {}, data: SmsPopupModel());
                },
                child: Container(
                  width: 56,
                  height: 24,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: DSColors.main_color_blue,
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                  ),
                  child: Center(
                    child: Text(
                      "充值",
                      style: TextStyle(
                          color: DSColors.main_color_blue, fontSize: 14),
                    ),
                  ),
                ),
              );
            } else {
              return DSTouchable(
                  onPress: () {
                    // Get.put(PayController()).paySubmit(
                    //   selectType: "third",
                    // );
                    Get.put(PayController()).paySubmit(
                        model: ProductRequest(
                          orderCode: Get.put(PayController())
                              .testInputController
                              .value
                              .text,
                          // orderCode: "",
                        ),
                        type: BuyType.product,
                        callBack: (value) {
                          // print('print 14:55: $value');
                        });
                    // SmsPopup.show(result: (value) {}, data: SmsPopupModel());
                  },
                  child: Center(
                      child: Row(
                    children: [
                      DSImage.asset(
                        'assets/images/wallet/icon_prepaid.png',
                        height: 16,
                        width: 16,
                      ),
                      Text(
                        "抵用￥$priceYuan元",
                        style: TextStyle(
                            color: DSColors.main_color_blue, fontSize: 12),
                      ),
                    ],
                  )));
            }
          })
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      margin: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      height: 48,
      child: DSTouchable(
        onPress: () {
          submitOrder();
        },
        child: Container(
          height: 45,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(25)),
            color: DSColors.main_color_blue,
          ),
          child: Center(
            child: Text(
              "立即支付",
              style: TextStyle(color: DSColors.white, fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }

  ///获取优惠券，普通优惠券和vip前后关联，先后关系
  void getCoupons(List<String> couponCodes) {
    Future.delayed(Duration.zero, () async {
      discounts(await _submitController.getCoupons(chooseSpec));
      final String provinceCode =
          _addressController.customerChooseAddress.provinceCode ?? "";
      //final List<String> couponCodes = [];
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
    if (goodsInfo.value.product?.typeCode == "logistics" &&
        logistic.value == false) {
      DSDialog.show(
          titleText: "收货地址提醒",
          messageText: "无法配送至收货地址所在地区,请重新选择收货地址",
          onConfirm: () {});
      return;
    }

    /// 测试提交支付
    final coupons = discounts;
    final vipCoupons = vipDiscount.value;
    const String memo1 = '留言';

    _addressController.customerChooseAddress.phone = phoneController.text;
    _addressController.customerChooseAddress.linkman = nameController.text;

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

  /// 收货地址标题
  TextStyle get title1 => TextStyle(color: DSColors.black3, fontSize: 14);

  ///  地址item
  Widget addItem(String title, TextEditingController controller,
      [TextInputType? type]) {
    return Row(
      children: [
        Text(title, style: title1),
        Flexible(
          child: TextField(
            controller: controller,
            textAlign: TextAlign.right,
            decoration: const InputDecoration(
                border: InputBorder.none, counterText: ''),
            keyboardType: type,
            maxLength: type != null ? 11 : 10,
          ),
        ),
      ],
    );
  }
}
