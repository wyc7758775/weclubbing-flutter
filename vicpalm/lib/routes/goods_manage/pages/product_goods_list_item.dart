import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/product_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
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
  }) : super(key: key) {
    itemData.initData(item);
  }

  /// 上下架
  void onPressStatus() {
    int status = (item.status == 2 || item.status == 4) ? 1 : 2;
    if (item.code != null && item.status != null) {
      if (status == 1) {
        _productManageController.productItemUpdateStatus(item.code!, status, _productManageController.productType);
      }else {
        DSDialog.show(
          titleText: '下架货源提示',
          messageText: "下架货源，代理货源的商品将会受到影响，请谨慎操作。现在已经有${item.agentNum ?? ""}人代理了该商品",
          confirmText: '确定',
          onConfirm: () {
            _productManageController.productItemUpdateStatus(item.code!, status, _productManageController.productType);
          },
        );
      }
    }
  }

  /// 删除商品
  void onPressDel() {
    if (item.code != null) {
      DSDialog.show(
        titleText: '删除货源提示',
        messageText: "代理货源的商品将会受到影响，请谨慎操作。",
        confirmText: '确定',
        onConfirm: () {
          _productManageController.productItemCancel(item.code!, _productManageController.productType);
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(GoodsPageKeys.goodsSourceDetails,
            parameters: {"code": item.code ?? ""});
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildGoodsType(context),
          _buildProductImages(context),
          _buildOffShelfContext(context),
          _buildProductInfo(context),
          _buildLine(context),
          _buildOptions(context),
        ],
      ),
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
    } else if (Util.entityProduct.contains(item.typeCode)) {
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
      ];
    }

    return Container(
        margin: EdgeInsets.only(top: context.wbSize.s12),
        padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
        child: Row(
          children: rowChildren,
        ));
  }

  Widget _buildProductImages(BuildContext context) {
    List<dynamic> imagesList = itemData.productImages;
    List<Widget> imagesListWidget = [];
    for (int i = 0; i < imagesList.length; i++) {
      String url = imagesList[i] as String;
      String imageUrl = url;
      if (Util.isVoid(url)) {
        imageUrl = Util.getVideoShotImg(url, 1);
      }
      imagesListWidget.add(Container(
        margin: EdgeInsets.only(left: i > 0 ? context.wbSize.s12 : 0),
        clipBehavior: Clip.hardEdge,
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(6))),
        child: Stack(children: [
          DSImage.network(
            imageUrl,
            width: 100,
            height: 100,
          ),
          if (Util.isVoid(url))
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
          if (item.status == 3 ||
              item.status == 2 &&
                  _productManageController.productType == '货源已发布' &&
                  itemData.strStatus.isNotEmpty)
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
        ]),
      ));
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
          margin:
              EdgeInsets.only(top: context.wbSize.s6, left: context.wbSize.s12),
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
              maxLines: 1,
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
                text: TextSpan(children: <InlineSpan>[
                  const TextSpan(
                      text: '¥',
                      style: TextStyle(color: Color(0xffFF6F00), fontSize: 14)),
                  TextSpan(
                      text: itemData.goodsPrice,
                      style: const TextStyle(
                          color: Color(0xffFF6F00), fontSize: 18)),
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
      margin: EdgeInsets.symmetric(
          horizontal: context.wbSize.s16, vertical: context.wbSize.s12),
    );
  }

  /// 6. 功能按钮 编辑 - 更多 - 上下架 - 销售量
  Widget _buildOptions(BuildContext context) {
    bool isEstate = item.typeCode == 'estate';
    if (_productManageController.productType == '货源已下架') {
      final Widget productWidget = Row(
        children: [
          DSButton(
            text: "上架",
            type: DSButtonType.primary,
            onPress: onPressStatus,
          ),
          const SizedBox(
            width: 8,
          ),
          if (!isEstate)
            DSButton(
              text: "删除",
              onPress: onPressDel,
            ),
          if (!isEstate)
            const SizedBox(
              width: 8,
            ),
          if (!isEstate)
            DSButton(
              text: "编辑",
              onPress: () => _productManageController.navRouters('编辑货源',
                  code: item.code, typeCode: item.typeCode),
            ),
          const SizedBox(
            width: 16,
          )
        ],
      );
      return Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 0, 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [const SizedBox(), productWidget],
        ),
      );
    } else {
      /// 按钮上架下架的状态 1 -> 下架 || 2 4 -> 上架
      String strStatusOp = item.status == 1 ? '下架' : '上架';
      List<Widget> childrenRow = [];
      if (!isEstate) {
        childrenRow.add(DSButton(
          text: "发布自卖",
          type: DSButtonType.primary,
          onPress: () => _productManageController.navRouters('发布自卖',
              code: item.code, typeCode: item.typeCode),
        ));
        childrenRow.add(const SizedBox(
          width: 8,
        ));
      } else {
        childrenRow.add(DSButton(
          text: strStatusOp,
          onPress: onPressStatus,
        ));
        childrenRow.add(const SizedBox(
          width: 8,
        ));
        childrenRow.add(DSButton(
          text: "查看在售",
          onPress: () {},
        ));
        childrenRow.add(const SizedBox(
          width: 8,
        ));
      }

      if (_productManageController.productType != '货源未发布') {
        childrenRow.add(DSButton(
          text: "代理申请",
          onPress: () {},
        ));
        childrenRow.add(const SizedBox(
          width: 8,
        ));
      }
      if (!isEstate) {
        childrenRow.add(_buildPopMenuButton(context));
      }
      childrenRow.add(const SizedBox(
        width: 16,
      ));
      final Widget productWidget = Row(
        children: childrenRow,
      );
      return Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 0, 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [const SizedBox(), productWidget],
        ),
      );
    }
  }

  Widget _buildPopMenuButton(BuildContext context) {
    /// 按钮上架下架的状态 1 -> 下架 || 2 4 -> 上架
    String strStatusOp = item.status == 1 ? '下架' : '上架';

    return DSPopoverButton(
      allowClick: true,
      direction: DSPopoverDirection.top,
      popoverBoxShadow: const [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 5.0,
        )
      ],
      popoverBuilder: (context) {
        bool isEstate = item.typeCode == 'estate';
        return DSPopoverActions(
          children: <Widget>[
            if (!isEstate)
              DSPopoverAction(
                text: '编辑货源',
                onPress: () => _productManageController.navRouters('编辑货源',
                    code: item.code, typeCode: item.typeCode),
              ),
            DSPopoverAction(
              text: strStatusOp,
              onPress: onPressStatus,
            ),
            DSPopoverAction(
              text: '查看在售',
              onPress: () => _productManageController.navRouters('查看在售'),
            ),
            if (!isEstate)
              DSPopoverAction(
                text: '删除货源',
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
    );
  }
}
