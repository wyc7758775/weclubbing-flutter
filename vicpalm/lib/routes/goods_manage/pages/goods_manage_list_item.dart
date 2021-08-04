import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_item_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/profile_image.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///  商品/货源管理的item
// ignore: must_be_immutable
class GoodsManageItem extends StatefulWidget {
  ///
  GoodsManageItem(
      {Key? key,
      this.goodsItem,
      this.type,
      AgentManageReponseEntityList? agentItem})
      : super(key: key);

  /// 商品信息
  GoodsManageReponseList? goodsItem;

  /// 代理商品类型
  AgentManageReponseEntityList? agentItem;

  ///
  String? type;

  @override
  _GoodsManageItemState createState() => _GoodsManageItemState();
}

class _GoodsManageItemState extends State<GoodsManageItem> {
  /// 商品控制器
  final _goodsManageController = Get.put(GoodsManageController());

  /// 商品管理控制器
  final _goodsManageItemController = Get.put(GoodsManageItemController());

  @override
  void initState() {
    super.initState();
  }

  /// 初始化
  @override
  Widget build(BuildContext context) {
    _goodsManageItemController.getGoodsItemInfo(widget.goodsItem);
    if (widget.type == 'agent') {
      return const DSText(
        data: 'ad',
      );
    } else {
      return DSTouchable(
          onPress: () => _goodsManageItemController.routerGoodsDetail(
              widget.goodsItem?.code ?? '',
              _goodsManageItemController.goodsHeadImg),
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
            child: Container(
              decoration: BoxDecoration(
                  color: DSColors.white,
                  borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  _buildMerchantInfo(),
                  _buildGoodsType(),
                  _buildGoodsInfo(context),
                  _buildOffShelfContext(),
                  _buildOptions()
                ],
              ),
            ),
          ));
    }
  }

  //  一共五个层级
  /// 1. 商家信息 跳转商家主页
  Widget _buildMerchantInfo() {
    if (!_goodsManageController.isAgent) {
      return const SizedBox();
    }
    return _buildContent(
        child: Row(
      children: [
        ProfileImage(
          _goodsManageItemController.merchantHeadImg,
          width: 30,
          height: 30,
        ),
        const SizedBox(width: CustomTheme.space8),
        const DSText(
          data: '旅行社ZS',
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
    return _buildContent(
        child: Row(
      children: [
        ProfileImage(
          _goodsManageItemController.goodsHeadImg,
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
                  data: _goodsManageItemController.goodsTitle,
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
                          TagTypeGoods(
                            typeCode: widget.goodsItem!.product!.typeCode,
                            addressType: widget.goodsItem!.addressType,
                            goodsPay: widget.goodsItem!.typeCode,
                          )
                        ]),
                  )
                ],
              )
            ],
          ),
        )
      ],
    ));
  }

  Widget _buildPriceText() {
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (_goodsManageController.isAgent)
            const DSText(
              data: '出厂价',
            )
          else
            Container(),
          const SizedBox(
            width: 4,
          ),
          DSText(
              data: '¥', style: TextStyle(color: DSColors.red, fontSize: 11)),
          DSText(
            data: _goodsManageItemController.goodsPrice,
            style: TextStyle(color: DSColors.red, fontSize: 13),
          )
        ],
      ),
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
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 0, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          DSText(
            data: '销售量：${_goodsManageItemController.totalNum}',
            style: TextStyle(color: DSColors.color_858C96),
          ),
          Row(
            children: [
              DSButton(
                text: "编辑",
                onPress: () {},
              ),
              const SizedBox(
                width: 8,
              ),
              DSPopoverButton(
                allowClick: true,
                direction: DSPopoverDirection.top,
                popoverBuilder: (context) {
                  void onPress(String key) {
                    // ignore: avoid_print
                    print(key);
                  }

                  return DSPopoverActions(
                    children: <Widget>[
                      DSPopoverAction(
                        icon: Icons.add,
                        text: '复制发布',
                        onPress: () => onPress('复制发布'),
                      ),
                      DSPopoverAction(
                        icon: Icons.edit,
                        text: '上架商品',
                        onPress: () => onPress('上架商品'),
                      ),
                      DSPopoverAction(
                        icon: Icons.edit,
                        text: '删除商品',
                        onPress: () => onPress('删除商品'),
                      ),
                    ],
                  );
                },
                builder: (_, show) => DSButton(
                  text: '更多',
                  onPress: show,
                ),
                activeBuilder: (_, show) => DSButton(
                  text: '更多',
                  onPress: show,
                ),
              ),
              const SizedBox(
                width: 8,
              )
            ],
          )
        ],
      ),
    );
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
