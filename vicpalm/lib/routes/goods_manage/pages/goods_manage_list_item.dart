import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/product_goods_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/self_goods_list_item.dart';
import 'package:flutter/material.dart';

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
      {Key? key, this.goodsItem, this.type, this.isAgentGoodsTab = false, this.agentItem, this.productItem})
      : super(key: key);

  /// 商品信息
  final GoodsManageReponseList? goodsItem;

  /// 代理商品类型
  AgentManageReponseEntityList? agentItem;

  /// 货源商品类型
  ProductManageReponseList? productItem;

  ///
  GoodsItemType? type = GoodsItemType.shelf;

  /// 代理tab页item
  bool isAgentGoodsTab;

  @override
  _GoodsManageItemState createState() => _GoodsManageItemState();
}

class _GoodsManageItemState extends State<GoodsManageItem> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  /// 初始化
  @override
  Widget build(BuildContext context) {
    Widget itemDetail = Container();
    if (widget.type == GoodsItemType.agent && widget.agentItem != null) {
      itemDetail = AgentGoodsListItem(item: widget.agentItem!);
    } else if (widget.type == GoodsItemType.shelf && widget.goodsItem != null) {
      itemDetail = SelfGoodsListItem(item: widget.goodsItem!, isAgentGoodsTab: widget.isAgentGoodsTab);
    } else if (widget.type == GoodsItemType.product && widget.productItem != null) {
      itemDetail = ProductGoodsListItem(item: widget.productItem!);
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        decoration: BoxDecoration(
            color: DSColors.white, borderRadius: BorderRadius.circular(16)),
        child: itemDetail,
      ),
    );
  }
}
