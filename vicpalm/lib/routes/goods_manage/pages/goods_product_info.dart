import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/badge/badge.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

///
// ignore: must_be_immutable
class GoodsInfoProduct extends StatelessWidget {
  ///
  GoodsInfoProduct(
      {Key? key,
      this.images,
      this.title,
      this.goodsPrice,
      this.suggestedPrice,
      this.returnAbleStr,
      this.autoAgentValue})
      : super(key: key);

  /// 当前货源图片组
  List? images;

  /// 货源名称
  String? title;

  /// 货源出厂价区间
  String? goodsPrice;

  /// 建议零售价区间
  String? suggestedPrice;

  ///
  String? returnAbleStr;

  ///
  String? autoAgentValue;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _buildImages(),
      _buildProductTitle(),
      _buildProductPrice(),
      _buildProductTags()
    ]);
  }

  Widget _buildImages() {
    if (images!.isEmpty) {
      return const SizedBox();
    }

    final List<Widget> swiperImages = [];
    for (int i = 0; i < images!.length; i++) {
      swiperImages.add(Row(
        children: [
          DSImage.network(
            images![i].toString(),
            width: 100,
            height: 90,
          ),
          SizedBox(
            width: DSCommonStyles.spacingXs,
          )
        ],
      ));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: DSCommonStyles.borderSm),
      child: Container(
        constraints: const BoxConstraints(
          minWidth: 343,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: swiperImages,
        ),
      ),
    );
  }

  Widget _buildProductTitle() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: DSCommonStyles.spacingXs),
      child: Column(
        children: [
          SizedBox(
            height: DSCommonStyles.spacingXs,
          ),
          DSText(
            data: title,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            softWrap: true,
            style: CustomTheme.title4,
          )
        ],
      ),
    );
  }

  Widget _buildProductPrice() {
    return Container(
        padding: EdgeInsets.symmetric(horizontal: DSCommonStyles.spacingXs),
        child: Column(
          children: [
            SizedBox(
              height: DSCommonStyles.spacingXs,
            ),
            Row(
              children: [
                DSText(
                    data: '¥',
                    style: TextStyle(color: DSColors.red, fontSize: 11)),
                DSText(
                  data: goodsPrice,
                  style: TextStyle(color: DSColors.red, fontSize: 16),
                ),
                SizedBox(
                  width: DSCommonStyles.spacingXs,
                ),
                DSText(
                    data: '建议零售价',
                    style: TextStyle(color: DSColors.black9, fontSize: 11)),
                DSText(
                    data: '¥',
                    style: TextStyle(color: DSColors.black9, fontSize: 11)),
                DSText(
                  data: suggestedPrice,
                  style: TextStyle(color: DSColors.black9, fontSize: 13),
                )
              ],
            ),
          ],
        ));
  }

  /// 长期有效、支持退货、一键代理
  Widget _buildProductTags() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: DSCommonStyles.spacingXs),
      child: Column(
        children: [
          SizedBox(
            height: DSCommonStyles.spacingXs,
          ),
          Row(
            children: [
              DSBadge(
                content: returnAbleStr.toString(),
                textStyle: const TextStyle(color: Color(0xffFFB74D)),
                color: Colors.transparent,
              ),
              SizedBox(
                width: DSCommonStyles.spacingXs,
              ),
              DSBadge(
                content: autoAgentValue.toString(),
                textStyle: TextStyle(color: DSColors.primaryColor),
                color: Colors.transparent,
              ),
            ],
          )
        ],
      ),
    );
  }
}
