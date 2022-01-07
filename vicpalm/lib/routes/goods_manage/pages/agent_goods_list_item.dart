import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_goods_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/avatar_preview/avatar_preview.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'goods_info.dart';
import 'goods_manage_list_item.dart';

/// 代理商品列表item
class AgentGoodsListItem extends StatelessWidget {
  /// 接口数据
  final AgentManageReponseEntityList item;

  /// 显示数据
  final itemData = AgentGoodsItem();

  /// 商品列表控制器
  final _goodsManageController = Get.find<GoodsManageController>();

  ///
  AgentGoodsListItem({
    Key? key,
    required this.item,
  }) : super(key: key) {
    itemData.initData(item);
  }

  /// 退出代理
  void exitAgentApply() {
    if (item.code != null) {
      DSDialog.show(
        titleText: '提示',
        messageText: "是否退出该商品的代理商代理",
        confirmText: '确定',
        onConfirm: () {
          _goodsManageController.productCancelAgent(
              item.code!, _goodsManageController.agentGoodsType);
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(GoodsPageKeys.goodsSourceDetails,
            parameters: {"code": item.productCode ?? ""});
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildGoodsType(context),
          _buildEventInfo(context),
          _buildOffShelfContext(context),
          _buildLine(context),
          _buildOptions(context),
        ],
      ),
    );
  }

  /// 1. 商家信息 跳转商家主页
  Widget _buildMerchantInfo(BuildContext context) {
    return DSTouchable(
      onPress: () {},
      child: Container(
        margin: EdgeInsets.only(top: context.wbSize.s10),
        padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
        child: Row(
          children: [
            AvatarPreview(
              src: itemData.merchantHeadImg,
              width: 18,
              height: 18,
            ),
            SizedBox(width: context.wbSize.s10),
            Text(
              itemData.merchantName,
              style: context.t12.color_27292b(context),
            ),
            const Icon(Icons.arrow_forward_ios,
                size: 10, color: Color(0xff858C96))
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
      } else if (Util.entityProduct.contains(item.product!.typeCode!)) {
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
    } else {
      rowChildren = [
        if (imgString.isNotEmpty)
          DSImage.asset(
            imgString,
            width: context.wbSize.s16,
            height: context.wbSize.s16,
          ),
        SizedBox(width: context.wbSize.s4),
        Text(
          itemData.goodsTypeText,
          style: TextStyle(color: itemData.goodsTypeFontColor),
        ),
        Expanded(child: Container()),
        if (item.product!.orderLogisticsTemple != null &&
            item.product!.orderLogisticsTemple!.name != null &&
            item.product!.orderLogisticsTemple!.name!.isNotEmpty)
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
        ));
  }

  /// 3. 商品信息主体信息
  Widget _buildEventInfo(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: context.wbSize.s8),
      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
      child: GoodsInfoWidget(
          goodsHeadImg: itemData.goodsHeadImg,
          goodsTitle: itemData.goodsTitle,
          goodsPrice: itemData.goodsPrice,
          // strStatus: itemData.strStatus,
          typeCode: item.product?.typeCode,
          goodsType: GoodsItemType.agent),
    );
  }

  /// 4. 当前商品状态说明：客服审核状态 - 客服下架原因说明
  Widget _buildOffShelfContext(BuildContext context) {
    List<Widget> childrenWidget = [];
    if (item.status == 4 && item.currentAuditEventSub != null) {
      childrenWidget.add(
        Container(
          margin:
              EdgeInsets.only(top: context.wbSize.s6, left: context.wbSize.s12),
          child: Text(
            "下架原因：${item.currentAuditEventSub!.reasonName}",
            style: context.t11.color_red(context),
          ),
        ),
      );
    }

    if (item.status == 2 && item.memo != null && item.memo!.isNotEmpty) {
      childrenWidget.add(
        Container(
          margin:
              EdgeInsets.only(top: context.wbSize.s6, left: context.wbSize.s12),
          child: Text(
            item.memo!,
            style: context.t11.color_red(context),
          ),
        ),
      );
    }

    if (item.status == 5) {
      childrenWidget.add(
        Container(
          margin:
              EdgeInsets.only(top: context.wbSize.s6, left: context.wbSize.s12),
          child: Text(
            "待客服审核",
            style: context.t11.color_red(context),
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: childrenWidget,
    );
  }

  /// 5. 分割线
  Widget _buildLine(BuildContext context) {
    return Container(
      height: 1,
      color: const Color(0xffF1F2F5),
      margin: EdgeInsets.symmetric(
          horizontal: context.wbSize.s16, vertical: context.wbSize.s12),
    );
  }

  /// 6. 功能按钮 编辑 - 更多 - 上下架 - 销售量
  Widget _buildOptions(BuildContext context) {
    final Map<String, Widget> agentOptions = {
      '代理待发布': Row(
        children: [
          DSButton(
            text: "一键发布",
            type: DSButtonType.primary,
            onPress: () => _goodsManageController.navRouters("一键发布",
                productTypeCode: item.product?.typeCode,
                code: item.productCode),
          ),
          const SizedBox(
            width: 8,
          ),
          DSButton(
            text: "退出代理",
            onPress: exitAgentApply,
          ),
          const SizedBox(
            width: 8,
          )
        ],
      ),
      '代理待审核': Row(
        children: [
          DSButton(
            text: "查看详情",
            onPress: () {},
          ),
          const SizedBox(
            width: 8,
          ),
          DSButton(
            text: "取消申请",
            onPress: exitAgentApply,
          ),
          const SizedBox(
            width: 8,
          )
        ],
      )
    };
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 0, 16),
      child: Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(),
              agentOptions[_goodsManageController.agentGoodsType] ?? Container()
            ],
          )),
    );
  }
}
