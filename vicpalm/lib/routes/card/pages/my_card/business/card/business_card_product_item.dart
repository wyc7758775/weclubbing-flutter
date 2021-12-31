import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_route_kyes.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/icon/icon.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 商品列表item
class BusinessCardProductItem extends StatelessWidget {
  ///
  BusinessCardProductItem({Key? key, required this.productItem})
      : super(key: key);

  /// 商务名片 控制器
  final _businessCardController = Get.find<BusinessCardController>();

  ///
  final GetCardMallGoodsListResponseDataList productItem;

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
        onPress: () {
          _businessCardController.currentProduct = productItem;
          _businessCardController
              .navRoutes<dynamic>(BusinessCardRouteKeys.goods);
        },
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            width: 158,
            child: Column(
              children: [
                _buildImage(),
                SizedBox(
                  height: Get.context!.wbSize.s4,
                ),
                _buildProductTitle(),
                SizedBox(
                  height: Get.context!.wbSize.s4,
                ),
                _buildTag(),
                SizedBox(
                  height: Get.context!.wbSize.s12,
                ),
                _buildPrice(context),
                SizedBox(
                  height: Get.context!.wbSize.s16,
                ),
              ],
            ),
          ),
        ));
  }

  Widget _buildImage() {
    final image = Commons.getGoodsImg(productItem.fileJson ?? "").isEmpty
        ? ""
        : Commons.getGoodsImg(productItem.fileJson ?? "")[0].toString();
    return DSImage.network(
      image,
      width: 158,
      height: 158,
      shape: BoxShape.rectangle,
      borderRadius:
          BorderRadius.all(Radius.circular(Get.context!.wbSize.radius12)),
    );
  }

  Widget _buildProductTitle() {
    final productTitle = productItem.title ?? '数据异常';
    return Row(
      children: [
        Expanded(
          child: Text(
            productTitle,
            style: Get.context!.t14.fw500,
          ),
        )
      ],
    );
  }

  Widget _buildTag() {
    return TagTypeGoods(
      addressType: productItem.addressType ?? 'merchant',
      typeCode: productItem.typeCode ?? 'virtual',
    );
  }

  /// todo: 这里的hot字段没看到咧
  Widget _buildPrice(BuildContext context) {
    String priceInString =
        Util.getPriceInFen2yuan(productItem.minPrice.toString());
    if (productItem.minPrice != productItem.maxPrice) {
      priceInString =
          '${productItem.minPrice.toString()} -  ${productItem.maxPrice.toString()}';
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text.rich(TextSpan(children: [
          TextSpan(
              text: '¥',
              style: context.adaptTextStyle(8).color_ff3b30(context)),
          TextSpan(
              text: priceInString,
              style: context.adaptTextStyle(14).color_ff3b30(context)),
        ])),
        Row(
          children: [
            DSIcon(
                size: context.wbSize.iconSize12,
                icon: WBIcons.icon_forward_fill,
                color: Colors.black54),
            SizedBox(
              width: context.wbSize.s2,
            ),
            Text(
              '0',
              style: context.adaptTextStyle(12).color_grey2(context),
            )
          ],
        ),
      ],
    );
  }
}
