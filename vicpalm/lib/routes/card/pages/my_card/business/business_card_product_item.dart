import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/icon/icon.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 名片详情 - 商品列表item
class BusinessCardProductItem extends StatelessWidget {
  ///
  const BusinessCardProductItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: const Color(0xffffffff),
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
    );
  }

  Widget _buildImage() {
    return Container(
      width: 158,
      height: 158,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        // color: Color(0x11f3f3f3),
        color: const Color(0x91535E6E),
      ),
    );
  }

  Widget _buildProductTitle() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Get.context!.wbSize.s8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '线上商城搭建',
              style: Get.context!.t14.fw500,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTag() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Get.context!.wbSize.s8),
      child: const TagTypeGoods(
        typeCode: 'virtual',
        addressType: 'merchant',
      ),
    );
  }

  Widget _buildPrice(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text.rich(TextSpan(children: [
            TextSpan(
                text: '¥',
                style: context.adaptTextStyle(8).color_ff3b30(context)),
            TextSpan(
                text: '78.00',
                style: context.adaptTextStyle(14).color_ff3b30(context)),
          ])),
          Row(
            children: [
              DSIcon(
                  size: context.wbSize.iconSize12,
                  icon: DSIcons.fireO,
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
      ),
    );
  }
}
