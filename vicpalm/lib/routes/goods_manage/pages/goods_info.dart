import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/profile_image.dart';
import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/badge/badge.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

import 'goods_manage_list_item.dart';

/// 订单管理中商品主要信息
// ignore: must_be_immutable
class GoodsInfoWidget extends StatelessWidget {
  /// 商品列表控制器
  final _goodsManageController = Get.put(GoodsManageController());

  ///
  GoodsInfoWidget(
      {Key? key,
      required this.goodsHeadImg,
      required this.goodsTitle,
      required this.goodsPrice,
      this.endTime,
      this.typeCode,
      this.addressType,
      this.goodsPay,
      this.goodsType = GoodsItemType.shelf})
      : super(key: key);

  /// 商品默认预览图
  String goodsHeadImg = '';

  /// 商品名称
  String goodsTitle = '商品名称';

  /// 商品价格
  String goodsPrice = '0';

  /// 截止时间
  String? endTime;

  ///
  String? typeCode;

  ///
  String? addressType;

  /// 玩法typeCode
  String? goodsPay;

  /// 商品类别：自卖还是代理 shelf - agent
  GoodsItemType? goodsType;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ProfileImage(
          src: goodsHeadImg,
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
                    147, // 减掉商品详情图片 + space middle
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
              _buildPriceText(),
              Column(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width - 147,
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildVaild(),
                          _buildAgentTags(),
                          if (goodsType == GoodsItemType.shelf)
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(
          width: 4,
        ),
        if (goodsType == GoodsItemType.agent)
          const DSText(
            data: '出厂价：',
          ),
        const SizedBox(
          width: 4,
        ),
        DSText(data: '¥', style: TextStyle(color: DSColors.red, fontSize: 11)),
        DSText(
          data: goodsPrice,
          style: TextStyle(color: DSColors.red, fontSize: 13),
        )
      ],
    );
  }

  /// 自卖商品的有效期
  Widget _buildVaild() {
    if (goodsType != GoodsItemType.shelf && endTime != '') {
      return const SizedBox();
    }
    return DSText(
      data: endTime ?? '',
    );
  }

  /// 代理商品代发布和审核中tag样式
  Widget _buildAgentTags() {
    if (goodsType != GoodsItemType.agent) return const SizedBox();

    final Map<String, String> contents = {'代理待发布': '待发布', '代理待审核': '待审核'};
    final String? currentContent =
        contents[_goodsManageController.agentGoodsTyep.toString()];

    final Color fontColor = _goodsManageController.agentGoodsTyep == '代理待发布'
        ? const Color(0xff2E6DFF)
        : const Color(0xffFF6300);
    final Color bgColor = _goodsManageController.agentGoodsTyep == '代理待发布'
        ? const Color(0x112E6DFF)
        : const Color.fromARGB(30, 255, 111, 0);

    return DSBadge(
      content: currentContent ?? '',
      textStyle: TextStyle(color: fontColor),
      color: bgColor,
    );
  }
}
