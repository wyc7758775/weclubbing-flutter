import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 商品动态信息
class OrderProductItem extends StatelessWidget {
  ///
  const OrderProductItem(
      {Key? key,
      required this.orderInstance,
      this.isMerge,
      this.index,
      this.buttons})
      : super(key: key);

  ///
  final OrderInfoEntity orderInstance;

  /// 是否是合并订单商品
  final bool? isMerge;

  /// 不是合并订单商品的的索引值
  final int? index;

  /// 按钮里面的的功能
  final Widget Function(OrderInfoItems item, int index)? buttons;

  @override
  Widget build(BuildContext context) {
    final List<Widget> currentProduct = [];
    if (orderInstance.items!.isEmpty) {
      return const SizedBox();
    }
    if (isMerge != null && isMerge == false) {
      currentProduct.add(_buildItems(context, 0, orderInstance.items!.length));
    } else {
      for (int i = 0; i < orderInstance.items!.length; i++) {
        currentProduct
            .add(_buildItems(context, i, orderInstance.items!.length));
      }
    }

    return Column(children: currentProduct);
  }

  /// 单个商品的样式
  /// @index 商品的数组索引值
  Widget _buildItems(BuildContext context, int index, int maxLength) {
    if (orderInstance.items!.isEmpty) {
      return const SizedBox();
    }
    final OrderInfoItems items = orderInstance.items![0];
    final Map _goodsImages = json.decode(
      items.productFileUrls![0].toString(),
    ) as Map;
    final List images = _goodsImages["illustration"] as List;
    final String goodsImage = images[0].toString();
    final String goodsName = items.productName ?? '';
    final String goodsSku = items.skuName ?? '';
    final String num = items.num.toString();
    final String price = Util.getPriceInFen2yuan(items.price.toString());
    return Container(
      padding: EdgeInsets.only(bottom: index < maxLength - 1 ? 12 : 0),
      child: IntrinsicHeight(
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(8)),
              child: Image.network(
                goodsImage,
                width: 90,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
                child: Container(
              margin: const EdgeInsets.only(left: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                              child: DSText(
                            data: '$goodsName时间快点发货的空间撒谎富凯大厦空间发的啥看',
                            style: Get.context!.t14.fw500
                                .color_27292b(context)
                                .copyWith(height: 1.4),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          )),
                          SizedBox(
                            width: DSCommonStyles.spacingSm,
                          ),
                          DSText(
                            data: "￥$price",
                            style:
                                TextStyle(fontSize: 14, color: DSColors.black3),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: Get.context!.wbSize.s4,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: DSText(
                                data: goodsSku,
                                overflow: TextOverflow.ellipsis,
                                style: Get.context!.t12.color_858c96(context)),
                          ),
                          SizedBox(
                            width: DSCommonStyles.spacingSm,
                          ),
                          DSText(
                            data: "X$num",
                            style:
                                TextStyle(fontSize: 14, color: DSColors.black9),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: Get.context!.wbSize.s10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TagTypeGoods(
                        typeCode: orderInstance.items![0].typeCode,
                        addressType: orderInstance.addressType,
                        goodsPay: orderInstance.items![0].eventTypeCode,
                      ),
                      afterButtons(items, index),
                    ],
                  )
                ],
              ),
            )),
            // index > 0 && index < maxLength + 1
            //     ? SizedBox(height: DSCommonStyles.spacingXs)
            //     : const SizedBox()
          ],
        ),
      ),
    );
  }

  /// 订单详情中的售后列表
  Widget afterButtons(OrderInfoItems item, int index) {
    if (buttons == null) {
      return const SizedBox();
    }
    return buttons!(item, index);
  }
}
