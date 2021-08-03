import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// 商品信息
class GoodsMessage extends StatelessWidget {
  ///
  const GoodsMessage({Key? key, required this.goods}) : super(key: key);

  ///
  final GetGoodsInfoResponseData goods;

  @override
  Widget build(BuildContext context) {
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
        days > 365 ? "长期有效" : _timeService.format(format: "YYYY年MM月DD日HH:mm");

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
    final String _price = (minPrice / 100).toDouble().toString();

    /// 原价
    final String _originalPrice = (goods.product?.skus ?? []).length == 1
        ? ""
        : (minPrice == maxPrice)
            ? ""
            : maxPrice.toString();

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

    /// 标签
    String _addressTypeStr = "";
    if (goods.product?.typeCode != null) {
      switch (goods.product?.typeCode) {
        case "service":
          _addressTypeStr = "到店商品";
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

    return Container(
      padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
      decoration: BoxDecoration(
          border:
              Border(bottom: BorderSide(width: 12, color: DSColors.color_E5)),
          color: DSColors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                DSText(
                  data: "￥",
                  style: TextStyle(color: DSColors.color_FF6300, fontSize: 12),
                ),
                DSText(
                  data: _price,
                  style: TextStyle(color: DSColors.color_FF6300, fontSize: 18),
                ),
                const SizedBox(
                  width: 8,
                ),
                if (_originalPrice.isNotEmpty)
                  DSText(
                    data: "￥$_originalPrice",
                    style: TextStyle(
                        color: DSColors.black9,
                        fontSize: 12,
                        decoration: TextDecoration.lineThrough),
                  ),
                Expanded(child: Container()),
                DSText(
                  data: _endTime,
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                ),
              ],
            ),
          ),
          if (_bonus.isNotEmpty)
            DSTagTheme(
              data: DSTagThemeData(
                color: DSColors.color_FF6300.withOpacity(0.1),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                titleStyle:
                    TextStyle(fontSize: 8, color: DSColors.color_FF6300),
              ),
              child: DSTag(
                title: _bonus,
                isFold: false,
              ),
            ),
          Container(
            padding: const EdgeInsets.only(top: 10, bottom: 10),
            child: Row(
              children: [
                Expanded(
                    child: DSText(
                  data: _title,
                  style: TextStyle(fontSize: 14, color: DSColors.black3),
                ))
              ],
            ),
          ),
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
                              size: 12,
                              color: DSColors.black9,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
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
                          size: 12,
                          color: DSColors.black9,
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        DSText(
                          data: _addressTypeStr,
                          style:
                              TextStyle(fontSize: 12, color: DSColors.black9),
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
                            size: 12,
                            color: DSColors.black9,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          DSText(
                            data: _addressTypeStr,
                            style:
                                TextStyle(fontSize: 12, color: DSColors.black9),
                          ),
                        ],
                      ),
                    ),
                ],
              )),
              Row(
                children: [
                  Icon(
                    Icons.help_outline,
                    size: 12,
                    color: DSColors.black9,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  DSText(
                    data: "玩法说明",
                    style: TextStyle(fontSize: 12, color: DSColors.black9),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: DSColors.color_F2)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSTagTheme(
                  data: DSTagThemeData(
                    borderRadius: 4,
                    color: DSColors.color_F2,
                    titleStyle: TextStyle(color: DSColors.black3, fontSize: 10),
                  ),
                  child: DSTag(
                    title: _returnAble,
                  ),
                ),
                if (_totalNum.isNotEmpty)
                  DSText(
                    data: _totalNum,
                    style: TextStyle(color: DSColors.black, fontSize: 10),
                  ),
                if (_penalty.isNotEmpty)
                  DSText(
                    data: _penalty,
                    style: TextStyle(color: DSColors.black, fontSize: 10),
                  ),
              ],
            ),
          ),
          SizedBox(
            height: 44,
            child: Row(
              children: [
                DSText(
                  data: "运费",
                  style: TextStyle(color: DSColors.black3, fontSize: 14),
                ),
                const SizedBox(
                  width: 9,
                ),
                DSText(
                  data: "天津发货",
                  style: TextStyle(color: DSColors.black9, fontSize: 12),
                ),
                const SizedBox(
                  width: 6,
                ),
                DSText(
                  data: "包邮",
                  style: TextStyle(color: DSColors.black9, fontSize: 12),
                ),
                Expanded(child: Container()),
                DSText(
                  data: "详情",
                  style: TextStyle(color: DSColors.black, fontSize: 12),
                ),
                Icon(
                  Icons.keyboard_arrow_right,
                  size: 15,
                  color: DSColors.black6,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
