import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/product_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/helpers/goods_manage_util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'goods_manage_list_item.dart';
import 'goods_options.dart';

/// 自卖商品列表item
class ProductGoodsListItem extends StatelessWidget {
  /// 数据
  final ProductManageReponseList item;

  /// 显示数据
  final itemData = ProductListItem();

  /// 控制器
  final _productManageController = Get.find<ProductManageController>();

  ///
  ProductGoodsListItem({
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
        _buildProductImages(context),
        _buildOffShelfContext(context),
        _buildProductInfo(context),
        _buildLine(context),
        _buildOptions(context),
      ],
    );
  }

  /// 2. 商品类型 实体商品/虚拟商品/定金商品
  Widget _buildGoodsType(BuildContext context) {
    if (item.typeCode == null) {
      return Container();
    }

    String imgString = "";
    if (Util.entityProduct.contains(item.typeCode)) {
      //实体商品图标
      imgString = 'assets/images/goods_manage/product_e.png';
    }else if (Util.entityProduct.contains(item.typeCode)) {
      //虚拟商品图标
      imgString = 'assets/images/goods_manage/product_v.png';
    }

    List<Widget> rowChildren;
    if (item.typeCode == 'estate') {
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

  Widget _buildProductImages(BuildContext context) {
    List<dynamic> imagesList = itemData.productImages;
    List<Widget> imagesListWidget = [];
    for (int i = 0; i < imagesList.length; i++) {
      String url = imagesList[i] as String;
      String imageUrl = url;
      if (GoodsManageUtil.isVideo(url)) imageUrl = GoodsManageUtil.videoShotImg(url);
      imagesListWidget.add(
        Container(
          margin: EdgeInsets.only(left: i > 0 ? context.wbSize.s12 : 0),
          clipBehavior: Clip.hardEdge,
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(6))),
          child: Stack(
              children: [
                DSImage.network(
                  imageUrl,
                  width: 100,
                  height: 100,
                ),
                if (GoodsManageUtil.isVideo(url))
                  Container(
                    width: 100,
                    height: 100,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.play_circle_outline,
                      color: context.color_white,
                      size: context.wbSize.iconSize32,
                    ),
                  ),
                if (item.status == 3 || item.status == 2 && _productManageController.productType == '货源已发布' && itemData.strStatus.isNotEmpty)
                  //已下架、已结束并且已发布
                  Container(
                    width: 100,
                    height: 90,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: context.color_black_80,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      itemData.strStatus,
                      style: context.t14.color_white(context),
                    ),
                  ),
              ]
          ),
        )
      );
    }
    return Container(
        margin: EdgeInsets.only(top: context.wbSize.s12),
        padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
        child: Row(
          children: imagesListWidget,
        ),
    );
  }

  /// 4. 当前商品状态说明：客服审核状态 - 客服下架原因说明
  Widget _buildOffShelfContext(BuildContext context) {
    List<Widget> childrenWidget = [];
    if (item.status == 4 && item.currentAuditProductSub != null) {
      childrenWidget.add(
        Container(
          margin: EdgeInsets.only(
              top: context.wbSize.s6, left: context.wbSize.s12),
          child: Text(
            "下架原因：${item.currentAuditProductSub!.reasonName}",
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

  Widget _buildProductInfo(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: context.wbSize.s12),
          if (item.name != null)
            Text(
              item.name!,
              style: context.t14.color_27292b(context),
              maxLines:1,
              overflow: TextOverflow.ellipsis,
            ),
          SizedBox(height: context.wbSize.s12),
          Row(
            children: [
              const Text(
                "出厂价",
                style: TextStyle(fontSize: 15, color: Color(0xffFF6F00)),
              ),
              const SizedBox(width: 5),
              RichText(
                text: TextSpan(
                    children: <InlineSpan>[
                      const TextSpan(text: '¥', style: TextStyle(color: Color(0xffFF6F00), fontSize: 14)),
                      TextSpan(text: itemData.goodsPrice, style: const TextStyle(color: Color(0xffFF6F00), fontSize: 18)),
                    ]),
              ),
              const SizedBox(width: 10),
              Text(
                "建议零售¥${itemData.suggestedPrice}",
                style: const TextStyle(fontSize: 11, color: Color(0xffA0A0A0)),
              ),
            ],
          ),
          SizedBox(height: context.wbSize.s12),
          Row(
            children: [
              Text(
                itemData.endTimeText,
                style: const TextStyle(fontSize: 12, color: Color(0xffA0A0A0)),
              ),
              const SizedBox(width: 10),
              Text(
                itemData.returnAbleStr,
                style: const TextStyle(fontSize: 12, color: Color(0xffFFB74D)),
              ),
              const SizedBox(width: 10),
              Text(
                itemData.autoAgentValue,
                style: const TextStyle(fontSize: 12, color: Color(0xff2E6DFF)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 分割线
  Widget _buildLine(BuildContext context) {
    return Container(
      height: 1,
      color: const Color(0xffF1F2F5),
      margin: EdgeInsets.symmetric(horizontal: context.wbSize.s16, vertical: context.wbSize.s12),
    );
  }

  /// 6. 功能按钮 编辑 - 更多 - 上下架 - 销售量
  Widget _buildOptions(BuildContext context) {
    return GoodsOptionsWidget(type: GoodsItemType.product);
  }
}
