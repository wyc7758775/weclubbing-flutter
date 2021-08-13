import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/profile_image.dart';
import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

/// 订单管理中商品主要信息
class GoodsInfoWidget extends StatelessWidget {
  ///
  GoodsInfoWidget(
      {Key? key,
      required this.goodsHeadImg,
      required this.goodsTitle,
      required this.goodsPrice,
      this.typeCode,
      this.addressType,
      this.goodsPay,
      this.goodsType = 'shelf'})
      : super(key: key);

  /// 商品默认预览图
  String goodsHeadImg = '';

  /// 商品名称
  String goodsTitle = '商品名称';

  /// 商品价格
  String goodsPrice = '0';

  ///
  String? typeCode;

  ///
  String? addressType;

  /// 玩法typeCode
  String? goodsPay;

  /// 商品类别：自卖还是代理 shelf - agent
  String? goodsType;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ProfileImage(
          goodsHeadImg,
          width: 90,
          height: 90,
        ),
        const SizedBox(width: CustomTheme.space8),
        SizedBox(
          height: 90,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width -
                    21 -
                    90 -
                    16 -
                    16 -
                    4, // 减掉商品详情图片 + space middle
                child: DSText(
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  softWrap: true,
                  data: goodsTitle,
                ),
              ),
              const SizedBox(
                height: CustomTheme.space4,
              ),
              Column(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width - 147,
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildPriceText(),
                          if (goodsType == 'shelf')
                            TagTypeGoods(
                              typeCode: typeCode,
                              addressType: addressType,
                              goodsPay: goodsPay,
                            )
                        ]),
                  )
                ],
              )
            ],
          ),
        )
      ],
    );
  }

  Widget _buildPriceText() {
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 4,
          ),
          if (goodsType == 'agent')
            const DSText(
              data: '出厂价：',
            ),
          const SizedBox(
            width: 4,
          ),
          DSText(
              data: '¥', style: TextStyle(color: DSColors.red, fontSize: 11)),
          DSText(
            data: goodsPrice,
            style: TextStyle(color: DSColors.red, fontSize: 13),
          )
        ],
      ),
    );
  }
}
