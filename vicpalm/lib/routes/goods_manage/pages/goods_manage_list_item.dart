import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_item_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/goods_options.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/goods_product_info.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/product_goods_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/self_goods_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/profile_image.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'agent_goods_list_item.dart';
import 'goods_info.dart';

/// 当前商品的类别
enum GoodsItemType {
  /// 自卖
  shelf,

  /// 代理
  agent,

  /// 货源
  product
}

///  商品/货源管理的item
// ignore: must_be_immutable
class GoodsManageItem extends StatefulWidget {
  ///
  GoodsManageItem(
      {Key? key, this.goodsItem, this.type, this.agentItem, this.productItem})
      : super(key: key);

  /// 商品信息
  final GoodsManageReponseList? goodsItem;

  /// 代理商品类型
  AgentManageReponseEntityList? agentItem;

  /// 货源商品类型
  ProductManageReponseList? productItem;

  ///
  GoodsItemType? type = GoodsItemType.shelf;

  @override
  _GoodsManageItemState createState() => _GoodsManageItemState();
}

class _GoodsManageItemState extends State<GoodsManageItem> {
  /// 商品管理控制器
  final _goodsManageItemController = Get.put(GoodsManageItemController());

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    Get.delete<GoodsManageItemController>();
  }

  /// 初始化
  @override
  Widget build(BuildContext context) {
    Widget itemDetail = Container();
    if (widget.type == GoodsItemType.agent && widget.agentItem != null) {
      _goodsManageItemController.getGoodsAgentItemInfo(widget.agentItem);
      itemDetail = AgentGoodsListItem(item: widget.agentItem!);
    } else if (widget.type == GoodsItemType.shelf && widget.goodsItem != null) {
      _goodsManageItemController.getGoodsItemInfo(widget.goodsItem);
      itemDetail = SelfGoodsListItem(item: widget.goodsItem!);
    } else if (widget.type == GoodsItemType.product && widget.productItem != null) {
      _goodsManageItemController.getProductItemInfo(widget.productItem);
      itemDetail = ProductGoodsListItem(item: widget.productItem!);
    }

    return DSTouchable(
        onPress: () => _goodsManageItemController.routerGoodsDetail(
            widget.goodsItem?.code ?? '',
            _goodsManageItemController.goodsHeadImg),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Container(
            decoration: BoxDecoration(
                color: DSColors.white, borderRadius: BorderRadius.circular(16)),
            child: itemDetail,
          ),
        ));
  }

  //  一共五个层级
  /// 1. 商家信息 跳转商家主页
  Widget _buildMerchantInfo() {
    //
    if (widget.type != GoodsItemType.agent) {
      return const SizedBox();
    }
    return _buildContent(
        child: Row(
      children: [
        ProfileImage(
          src: _goodsManageItemController.merchantHeadImg,
          width: 30,
          height: 30,
        ),
        const SizedBox(width: CustomTheme.space8),
        DSText(
          data: _goodsManageItemController.merchantName,
        ),
        const Icon(Icons.arrow_forward_ios, size: 14, color: Color(0xff858C96))
      ],
    ));
  }

  /// 2. 商品类型 实体商品/虚拟商品/定金商品
  Widget _buildGoodsType() {
    return _buildContent(
        child: Row(
      children: [
        Container(
          width: 30,
          height: 30,
          alignment: Alignment.center,
          child: const DSIcon(
            icon: Iconfont.iconVirtual,
          ),
        ),
        const SizedBox(width: CustomTheme.space4),
        DSText(
          data: _goodsManageItemController.goodsTypeText,
          style:
              TextStyle(color: _goodsManageItemController.goodsTypeFontColor),
        ),
      ],
    ));
  }

  /// 3. 商品信息主体信息
  Widget _buildGoodsInfo(BuildContext context) {
    if (widget.type == GoodsItemType.shelf) {
      return _buildEventInfo(context);
    } else if (widget.type == GoodsItemType.agent) {
      return _buildEventInfo(context);
    } else {
      return _buildProductInfo(context);
    }
  }

  /// 3.1 活动info
  Widget _buildEventInfo(BuildContext context) {
    return GoodsInfoWidget(
        goodsHeadImg: _goodsManageItemController.goodsHeadImg,
        goodsTitle: _goodsManageItemController.goodsTitle,
        goodsPrice: _goodsManageItemController.goodsPrice,
        endTime: _goodsManageItemController.endTimeText,
        typeCode: widget.type != GoodsItemType.agent
            ? widget.goodsItem!.product!.typeCode
            : null,
        addressType: widget.type != GoodsItemType.agent
            ? widget.goodsItem!.addressType
            : null,
        goodsPay: widget.type != GoodsItemType.agent
            ? widget.goodsItem!.typeCode
            : null,
        goodsType: widget.type);
  }

  /// 3.2 货源info
  Widget _buildProductInfo(BuildContext context) {
    return GoodsInfoProduct(
      images: _goodsManageItemController.productImages,
      title: _goodsManageItemController.goodsTitle,
      goodsPrice: _goodsManageItemController.goodsPrice,
      suggestedPrice: _goodsManageItemController.suggestedPrice,
      returnAbleStr: _goodsManageItemController.returnAbleStr,
      autoAgentValue: _goodsManageItemController.autoAgentValue,
    );
  }

  /// 4. 当前商品状态说明：客服审核状态 - 客服下架原因说明
  Widget _buildOffShelfContext() {
    return SizedBox(
      child: Column(
        children: [
          const SizedBox(
            height: 16,
          ),
          Container(
            height: 1,
            color: const Color(0xffF1F2F5),
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),
          const SizedBox(
            height: 8,
          ),
        ],
      ),
    );
  }

  /// 5. 功能按钮 编辑 - 更多 - 上下架 - 销售量
  Widget _buildOptions() {
    return GoodsOptionsWidget(type: widget.type);
  }

  /// 每个层级外框容器
  Widget _buildContent({Widget? child}) {
    return Container(
      padding: const EdgeInsets.fromLTRB(CustomTheme.space8, CustomTheme.space4,
          CustomTheme.space8, CustomTheme.space4),
      child: child,
    );
  }
}
