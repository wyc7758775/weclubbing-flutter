import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_item_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/profile_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'goods_info.dart';
import 'goods_manage_list_item.dart';

/// 代理商品列表item
class AgentGoodsListItem extends StatelessWidget {
  /// 商品管理控制器
  final _goodsManageItemController = Get.find<GoodsManageItemController>();

  /// 数据
  final AgentManageReponseEntityList item;

  ///
  AgentGoodsListItem({
    Key? key,
    required this.item,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildMerchantInfo(context),
        _buildGoodsType(context),
        _buildEventInfo(context),
      ],
    );
  }

  /// 1. 商家信息 跳转商家主页
  Widget _buildMerchantInfo(BuildContext context) {
    return DSTouchable(
      onPress: () {
        _goodsManageItemController.routerMerchantDetail();
      },
      child: Container(
        margin: EdgeInsets.only(top: context.wbSize.s10),
        padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
        child: Row(
          children: [
            ProfileImage(
              src: _goodsManageItemController.merchantHeadImg,
              width: 18,
              height: 18,
            ),
            SizedBox(width: context.wbSize.s10),
            Text(
              _goodsManageItemController.merchantName,
              style: context.t12.color_27292b(context),
            ),
            const Icon(Icons.arrow_forward_ios, size: 12, color: Color(0xff858C96))
          ],
        ),
      ),
    );
  }

  /// 2. 商品类型 实体商品/虚拟商品/定金商品
  Widget _buildGoodsType(BuildContext context) {
    if (item.product == null) {
      return Container();
    }

    String imgString = "";
    if (item.product!.typeCode != null) {
      if (Util.entityProduct.contains(item.product!.typeCode!)) {
        //实体商品图标
        imgString = 'assets/images/goods_manage/product_e.png';
      }else if (Util.entityProduct.contains(item.product!.typeCode!)) {
        //虚拟商品图标
        imgString = 'assets/images/goods_manage/product_v.png';
      }
    }

    List<Widget> rowChildren;
    if (item.product!.typeCode == 'estate') {
      //房地产商品
      rowChildren = [
        DSImage.asset(
          'assets/images/goods_manage/product_v.png',
          width: 56,
          height: 20,
        ),
        Text(
          '该类货源仅能在电脑后台编辑',
          style: context.t11.color_dadee2(context),
        ),
      ];
    }else {
      rowChildren = [
        if (imgString.isNotEmpty)
          DSImage.asset(
            imgString,
            width: 15,
            height: 15,
          ),
        SizedBox(width: context.wbSize.s4),
        Text(
          _goodsManageItemController.goodsTypeText,
          style:
          TextStyle(color: _goodsManageItemController.goodsTypeFontColor),
        ),
        if (item.product!.orderLogisticsTemple != null && item.product!.orderLogisticsTemple!.name != null && item.product!.orderLogisticsTemple!.name!.isNotEmpty)
          Text(
            "运费模板：${item.product!.orderLogisticsTemple!.name}",
            style: context.t12.color_abb1b8(context),
          ),
      ];
    }

    return Container(
        margin: EdgeInsets.only(top: context.wbSize.s12),
        padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
        child: Row(
          children: rowChildren,
        )
    );
  }

  /// 3. 商品信息主体信息
  Widget _buildEventInfo(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
      child: GoodsInfoWidget(
          goodsHeadImg: _goodsManageItemController.goodsHeadImg,
          goodsTitle: _goodsManageItemController.goodsTitle,
          goodsPrice: _goodsManageItemController.goodsPrice,
          endTime: _goodsManageItemController.endTimeText,
          typeCode: item.product?.typeCode,
          goodsType: GoodsItemType.agent),
    );
  }
}
