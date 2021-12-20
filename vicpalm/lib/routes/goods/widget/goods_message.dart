import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/location_manager.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/widgets/protocol/protocol_page.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:get/get.dart';

/// 商品信息
class GoodsMessage extends StatefulWidget {
  ///
  const GoodsMessage({Key? key, required this.goods}) : super(key: key);

  ///
  final GetGoodsInfoResponseData goods;

  @override
  _GoodsMessageState createState() => _GoodsMessageState();
}

class _GoodsMessageState extends State<GoodsMessage> {
  ///
  late GetGoodsInfoResponseData goods;

  /// 控制器
  final controller = Get.find<GoodsInfoController>();

  /// 是否已分享
  final isShare = false.obs;

  /// 定位数据
  final locationInfo = <String, Object>{}.obs;

  @override
  void initState() {
    goods = widget.goods;
    checkShared();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // getLocation();

    /// 商品名称
    final _title = goods.title ?? "";

    /// 活动时间
    final _timeNow = DateTime.now();
    final _timeService =
        DateTime.fromMillisecondsSinceEpoch(goods.endTime ?? 0).toLocal();
    final difference = _timeService.difference(_timeNow);

    /// 有效时长
    final int days =
        difference.inDays > 0 ? difference.inDays : -difference.inDays;
    final _endTime =
        days > 365 ? "长期有效" : _timeService.format(format: "yyyy年MM月dd日HH:mm");

    /// 是否支持退货
    final _returnAble = goods.product?.returnAble == 1 ? "支持退货" : "不可退货";

    /// 是否分享优惠
    final _shareTag = (goods.discounPriceYuan ?? 0) > 0 ? "分享优惠" : "";

    /// 销售量
    final _totalNum = goods.eventSales == null
        ? ""
        : "销售：${goods.eventSales?.totalNum.toString() ?? "0"}";

    /// 违约金
    String _penalty = "";

    int? minDamagePrice;
    int? maxDamagePrice;
    int? damagePrice;

    int minPrice = (goods.product?.skus ?? []).isNotEmpty
        ? ((goods.product?.skus ?? [])[0].price ?? 0)
        : 0;
    int maxPrice = 0;

    for (final GetGoodsInfoResponseDataProductSkus sku
        in goods.product?.skus ?? []) {
      if ((sku.damagePrice ?? 0) > (maxDamagePrice ?? 0)) {
        maxDamagePrice = sku.damagePrice;
      }
      if ((sku.damagePrice ?? 0) < (minDamagePrice ?? 0)) {
        minDamagePrice = sku.damagePrice;
      }
      if ((sku.price ?? 0) > maxPrice) {
        maxPrice = sku.price ?? 0;
      }
      if ((sku.price ?? 0) < minPrice) {
        minPrice = sku.price ?? 0;
      }
    }

    /// 折扣
    final String _price = Util.getPriceInFen2yuan(
        minPrice.toString()); //(minPrice / 100).toDouble().toString();

    /// 原价
    final String _originalPrice = (goods.product?.skus ?? []).length == 1
        ? ""
        : (minPrice == maxPrice)
            ? ""
            : maxPrice.toString();

    // final String _originalPrice = "6000.0";

    damagePrice = minDamagePrice;

    if (goods.product?.typeCode == "deposit" &&
        goods.product?.returnAble == 1 &&
        (minDamagePrice != null || maxDamagePrice != null)) {
      _penalty = "此商品包含违约金，如需退款，将被扣除违约金：¥$damagePrice";
    }

    final _bonus =
        ((goods.bonus ?? 0) > 0 && goods.typeCode == "universalRebate")
            ? "分享成交赚佣：￥${goods.bonusYuan}"
            : "";

    final _share = (goods.discountPrice ?? 0) > 0
        ? "购买前先分享，购买享受￥${(goods.discountPrice ?? 0) / 100}优惠"
        : "";

    /// 核销时间
    String finishTime = "";

    /// 标签
    String _addressTypeStr = "";
    if (goods.product?.typeCode != null) {
      switch (goods.product?.typeCode) {
        case "service":
          _addressTypeStr = "到店商品";
          if (goods.product?.autoFinishTime != null) {
            var temp = DateTime.now()
                .add(Duration(days: goods.product!.autoFinishTime!));
            finishTime = "需在${temp.format(format: "MM-dd HH:mm")}前核销使用";
          }
          break;
        case "logistics":
          _addressTypeStr = "物流商品";
          if (goods.addressType == "user") {
            _addressTypeStr = "物流商品";
          } else if (goods.addressType == "merchant") {
            _addressTypeStr = "到店商品";
          }
          break;
        case "virtual":
          _addressTypeStr = "虚拟商品";
          break;
        case "deposit":
          _addressTypeStr = "定金";
          break;
        case "estate":
          _addressTypeStr = "定金商品";
          break;
      }
    }

    return Column(
      children: [
        Container(
          padding:
              const EdgeInsets.only(left: 12, right: 12, top: 6, bottom: 12),
          color: DSColors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Text(
                            "￥",
                            style: TextStyle(
                              color: DSColors.color_FF3B30,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 2),
                          Text(
                            _price,
                            style: TextStyle(
                              color: DSColors.color_FF3B30,
                              fontSize: 24,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                      if (_originalPrice.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.only(bottom: 2),
                          child: Text(
                            "￥$_originalPrice",
                            style: TextStyle(
                                color: DSColors.black6,
                                fontSize: 13,
                                decoration: TextDecoration.lineThrough),
                          ),
                        ),
                    ],
                  ),
                  Expanded(child: Container()),
                  Text(
                    _endTime,
                    style: TextStyle(fontSize: 14, color: DSColors.black6),
                  ),
                ],
              ),
              // const SizedBox(height: 8),
              if (_bonus.isNotEmpty)
                Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(2),
                        bottomRight: Radius.circular(8),
                        bottomLeft: Radius.circular(2)),
                    color: DSColors.color_FF6300.withOpacity(0.1),
                  ),
                ),
              if (_bonus.isNotEmpty) const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                      child: Text(
                    _title,
                    style: TextStyle(
                        fontSize: 15,
                        color: DSColors.black3,
                        fontWeight: FontWeight.bold),
                  ))
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                      child: Text(
                    "该商品不参与优惠券活动，不可用预充值支付",
                    style: TextStyle(
                      color: DSColors.color_FF3B30,
                      fontSize: 12,
                    ),
                  ))
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: Row(
                    children: [
                      Row(
                        children: (goods.tags ?? []).map((String tag) {
                          return Container(
                            margin: const EdgeInsets.only(right: 20),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.check_circle_outline,
                                  size: 14,
                                  color: DSColors.black9,
                                ),
                                const SizedBox(width: 4),
                                DSText(
                                  data: tag,
                                  style: TextStyle(
                                      fontSize: 12, color: DSColors.black9),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 20),
                        child: Row(
                          children: [
                            Icon(
                              Icons.check_circle_outline,
                              size: 14,
                              color: DSColors.black9,
                            ),
                            const SizedBox(width: 4),
                            DSText(
                              data: _addressTypeStr,
                              style: TextStyle(
                                  fontSize: 12, color: DSColors.black9),
                            ),
                          ],
                        ),
                      ),
                      if (_shareTag.isNotEmpty)
                        Container(
                          margin: const EdgeInsets.only(right: 20),
                          child: Row(
                            children: [
                              Icon(
                                Icons.check_circle_outline,
                                size: 14,
                                color: DSColors.black9,
                              ),
                              const SizedBox(width: 4),
                              DSText(
                                data: _addressTypeStr,
                                style: TextStyle(
                                    fontSize: 12, color: DSColors.black9),
                              ),
                            ],
                          ),
                        ),
                    ],
                  )),
                  DSTouchable(
                    onPress: () {
                      Get.toNamed<dynamic>(
                        ProtocolPageKeys.protocolPage,
                        arguments: {
                          "title": "玩法说明", // 标题
                          "url": IndustryConstant.link_playIntroduce // url
                        },
                      );
                    },
                    child: Row(
                      children: [
                        Icon(
                          Icons.help_outline,
                          size: 14,
                          color: DSColors.black9,
                        ),
                        const SizedBox(width: 4),
                        DSText(
                          data: "玩法说明",
                          style:
                              TextStyle(fontSize: 12, color: DSColors.black6),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (_share.isNotEmpty)
                DSTouchable(
                  onPress: shareAction,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: DSColors.color_FF3B30.withOpacity(0.05),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/images/icon_share_discount.png",
                          width: 42,
                          height: 16,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _share,
                          style: TextStyle(
                              color: DSColors.color_FF3B30, fontSize: 11),
                        ),
                        Expanded(child: Container()),
                        Obx(() {
                          return Text(
                            isShare.value ? "已分享" : "分享",
                            style: TextStyle(
                                color: isShare.value
                                    ? DSColors.black6
                                    : DSColors.color_FF3B30,
                                fontSize: 11),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              if (_share.isNotEmpty) const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: DSColors.black6.withOpacity(0.1)),
                    child: Text(
                      _returnAble,
                      style: TextStyle(color: DSColors.black6, fontSize: 12),
                    ),
                  ),
                  if (_totalNum.isNotEmpty)
                    Text(
                      _totalNum,
                      style: TextStyle(color: DSColors.black3, fontSize: 12),
                    ),
                ],
              ),
              if (_share.isNotEmpty) const SizedBox(height: 8),
              if (_penalty.isNotEmpty)
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        _penalty,
                        style: TextStyle(color: DSColors.black3, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              if (finishTime.isNotEmpty) const SizedBox(height: 8),
              if (finishTime.isNotEmpty)
                Row(
                  children: [
                    Text(
                      finishTime,
                      style: TextStyle(color: DSColors.black6, fontSize: 13),
                    ),
                    Expanded(child: Container()),
                    Icon(Icons.help_outline, size: 14, color: DSColors.black6),
                    const SizedBox(width: 2),
                    Text(
                      "核销期限说明",
                      style: TextStyle(color: DSColors.black6, fontSize: 13),
                    ),
                  ],
                ),
            ],
          ),
        ),
        /*
        Container(
          height: 12,
        ),
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Column(
            children: [
              DSTouchable(
                onPress: () {
                  Get.toNamed<dynamic>(CompanyPageKeys.merchantNavigation,
                      parameters: {
                        "name": goods.merchant?.name ?? "",
                        "lat": (goods.merchant?.lat ?? 0).toString(),
                        "lng": (goods.merchant?.lng ?? 0).toString(),
                        "address": goods.merchant?.addr ?? ""
                      });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "导航",
                      style: TextStyle(color: DSColors.black3, fontSize: 14),
                    ),
                    Obx(() {
                      String distance = "";

                      if (((locationInfo["lat"] ?? 0.0) as double) > 0 &&
                          (goods.merchant?.lat ?? 0) > 0 &&
                          (goods.merchant?.lng ?? 0) > 0) {
                        distance =
                            "距离你${Commons.getDistance(lat1: locationInfo["lat"] as double, lng1: locationInfo["lng"] as double, lat2: goods.merchant!.lat!, lng2: goods.merchant!.lng!)}";
                      }

                      return distance.isNotEmpty
                          ? Text("",
                              style: TextStyle(
                                  color: DSColors.black6, fontSize: 14))
                          : Container();
                    })
                  ],
                ),
              ),
              const SizedBox(height: 12),
              DSTouchable(
                onPress: () {
                  Get.toNamed<dynamic>(CompanyPageKeys.merchantNavigation,
                      parameters: {
                        "name": goods.merchant?.name ?? "",
                        "lat": (goods.merchant?.lat ?? 0).toString(),
                        "lng": (goods.merchant?.lng ?? 0).toString(),
                        "address": goods.merchant?.addr ?? ""
                      });
                },
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/icon_address.png",
                      width: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                        child: Text(
                      goods.merchant?.addr ?? "",
                      style: TextStyle(color: DSColors.black3, fontSize: 14),
                    )),
                    const SizedBox(width: 12),
                    Icon(
                      Icons.keyboard_arrow_right,
                      size: 20,
                      color: DSColors.black9,
                    )
                  ],
                ),
              ),
            ],
          ),
        )*/
      ],
    );
  }

  /// 分享后调用已分享
  void shareAction() {
    controller
        .submitShared(
            eventCode: goods.code ?? "", typeCode: goods.typeCode ?? "")
        .then((value) {
      if (value) {
        checkShared();
      }
    });
  }

  /// 检查是否已分享
  void checkShared() {
    controller
        .getGoodsCouponsLists(
            goods.onshelfCode ?? "", goods.product?.skus?[0].properties ?? "")
        .then((value) {
      if (value.isNotEmpty) {
        isShare(true);
      }
    });
  }

  /// 获取定位
  void getLocation() {
    if (LocationManager.locationInfo["city"] != null) {
      locationInfo(LocationManager.locationInfo);
    }

    LocationManager().getLocation(
        isOnce: true,
        success: (value) {
          if (value["lat"] != null &&
              value["lng"] != null &&
              value["city"] != null) {
            locationInfo(value);
          }
        });
  }
}
