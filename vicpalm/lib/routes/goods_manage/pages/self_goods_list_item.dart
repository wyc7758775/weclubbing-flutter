import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/self_goods_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/goods_options.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'goods_info.dart';
import 'goods_manage_list_item.dart';

/// 自卖商品列表item
class SelfGoodsListItem extends StatelessWidget {
  /// 商品管理控制器
  // final _goodsManageItemController = Get.find<GoodsManageItemController>();

  /// 接口数据
  final GoodsManageReponseList item;

  /// 显示数据
  final itemData = SelfGoodsItem();

  ///
  SelfGoodsListItem({
    Key? key,
    required this.item,
  }) : super(key: key){
    itemData.initData(item);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildGoodsType(context),
        _buildEventInfo(context),
        _buildOffShelfContext(context),
        _buildLine(context),
        _buildOptions(context),
      ],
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
            width: context.wbSize.s15,
            height: context.wbSize.s15,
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
    return GoodsOptionsWidget(type: GoodsItemType.shelf, totalNum: itemData.totalNum);
  }
}
