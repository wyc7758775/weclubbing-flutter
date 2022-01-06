import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/self_goods_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/popover/popover.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'goods_info.dart';
import 'goods_manage_list_item.dart';

/// 自卖商品列表item
class SelfGoodsListItem extends StatelessWidget {
  /// 商品列表控制器
  final _goodsManageController = Get.find<GoodsManageController>();

  /// 接口数据
  final GoodsManageReponseList item;

  /// 显示数据
  final itemData = SelfGoodsItem();

  /// 代理tab页item
  bool isAgentGoodsTab;

  ///
  SelfGoodsListItem({
    Key? key,
    required this.item,
    this.isAgentGoodsTab = false,
  }) : super(key: key){
    itemData.initData(item);
  }

  /// 上下架
  void onPressStatus() {
    if (item.code != null && item.status != null) {
      int status = (item.status == 2 || item.status == 4) ? 1 : 2;
      String pagKey = isAgentGoodsTab ? _goodsManageController.agentGoodsType : _goodsManageController.shelfGoodsType;
      _goodsManageController.eventItemUpdateStatus(item.code!, status, pagKey);
    }
  }

  /// 编辑商品
  void onPressEdit() {
    _goodsManageController.navRouters("商品编辑",
        typeCode: item.typeCode, code: item.code, productTypeCode: item.product?.typeCode);
  }

  /// 删除商品
  void onPressDel() {
    if (item.code != null && item.typeCode != null) {
      DSDialog.show(
        titleText: '提示',
        messageText: "是否删除此商品",
        confirmText: '确定',
        onConfirm: () {
          String pagKey = isAgentGoodsTab ? _goodsManageController.agentGoodsType : _goodsManageController.shelfGoodsType;
          _goodsManageController.eventItemCancel(item.code!, item.typeCode!, pagKey);
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
            parameters: {"code": item.code ?? ""});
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
            width: context.wbSize.s16,
            height: context.wbSize.s16,
          ),
        SizedBox(width: context.wbSize.s4),
        Text(
          itemData.goodsTypeText,
          style:
          TextStyle(color: itemData.goodsTypeFontColor),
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

  /// 3.1 活动info
  Widget _buildEventInfo(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: context.wbSize.s12),
      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
      child: GoodsInfoWidget(
          goodsHeadImg: itemData.goodsHeadImg,
          goodsTitle: itemData.goodsTitle,
          goodsPrice: itemData.goodsPrice,
          endTime: itemData.endTimeText,
          strStatus: itemData.strStatus,
          typeCode: item.product?.typeCode,
          addressType: item.addressType,
          goodsPay: item.typeCode,
          goodsType: GoodsItemType.shelf),
    );
  }

  /// 4. 当前商品状态说明：客服审核状态 - 客服下架原因说明
  Widget _buildOffShelfContext(BuildContext context) {
    List<Widget> childrenWidget = [];
    if (item.status == 4 && item.currentAuditEventSub != null) {
      childrenWidget.add(
        Container(
          margin: EdgeInsets.only(top: context.wbSize.s6, left: context.wbSize.s12),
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
          margin: EdgeInsets.only(top: context.wbSize.s6, left: context.wbSize.s12),
          child: Text(
            item.memo!,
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
      margin: EdgeInsets.symmetric(horizontal: context.wbSize.s16, vertical: context.wbSize.s12),
    );
  }

  /// 6. 功能按钮 编辑 - 更多 - 上下架 - 销售量
  Widget _buildOptions(BuildContext context) {
    /// 按钮上架下架的状态 1 -> 下架 || 2 4 -> 上架
    String strStatusOp = item.status == 1 ? '下架' : '上架';

    /// 房地产
    if (item.typeCode == 'estate') {
      return DSTouchable(
        onPress: onPressStatus,
        child: Container(
          height: 28,
          width: 120,
          decoration: BoxDecoration(
              border: Border.all(
                  width: 1, color: context.color_2e6dff),
              borderRadius: BorderRadius.circular(14)),
          alignment: Alignment.center,
          child: Text(
            '$strStatusOp商品',
            style: context.t12.color_2e6dff(context),
          ),
        ),
      );
    }

    /// 售卖中的商品item功能按钮
    final Widget onSaleWidget = Row(
      children: [
        DSTouchable(
          onPress: onPressEdit,
          child: Container(
            height: 28,
            width: 80,
            decoration: BoxDecoration(
                border: Border.all(
                    width: 1, color: context.color_2e6dff),
                borderRadius: BorderRadius.circular(14)),
            alignment: Alignment.center,
            child: Text(
              '编辑',
              style: context.t12.color_2e6dff(context),
            ),
          ),
        ),
        const SizedBox(
          width: 8,
        ),
        DSPopoverButton(
          allowClick: true,
          direction: DSPopoverDirection.top,
          popoverBoxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5.0,
            )
          ],
          popoverBuilder: (context) {
            void onPress(String key) {
              // ignore: avoid_print
              print(key);
            }

            /// 按钮上架下架的状态 1 -> 下架 || 2 4 -> 上架
            String strStatusOp = item.status == 1 ? '下架' : '上架';
            return DSPopoverActions(
              children: <Widget>[
                DSPopoverAction(
                  icon: Icons.copy,
                  text: '复制发布',
                  onPress: () => onPress('复制发布'),
                ),
                DSPopoverAction(
                  icon: Icons.edit_outlined,
                  text: '$strStatusOp商品',
                  onPress: onPressStatus,
                ),
                DSPopoverAction(
                  icon: Icons.delete_outlined,
                  text: '删除商品',
                  onPress: onPressDel,
                ),
              ],
            );
          },
          builder: (_, show) => DSButton(
            plain: true,
            text: '更多',
            onPress: show,
          ),
          activeBuilder: (_, show) => const DSButton(
            plain: true,
            text: '更多',
          ),
        ),
        const SizedBox(
          width: 8,
        )
      ],
    );
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 0, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (item.totalNum != null)
            Text(
              '销售量：${item.totalNum}',
              style: context.t12.color_858c96(context),
            )
          else
            const SizedBox(),
          onSaleWidget
        ],
      ),
    );
  }
}
