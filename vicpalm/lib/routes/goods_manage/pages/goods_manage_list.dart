import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/goods_manage_list_item.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/list_search_bar.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/list_status_tag_bar.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/widgets/list_type_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 商品列表，货源管理
class GoodsManageList extends StatefulWidget {
  ///
  const GoodsManageList({Key? key, required this.goodsListType})
      : super(key: key);

  /// 当前是哪个列表的当中 自卖列表列表 - 代理商品列表
  final GoodsListType goodsListType;

  @override
  _GoodsManageListState createState() => _GoodsManageListState();
}

class _GoodsManageListState extends State<GoodsManageList>
    with TickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  /// 控制器
  final _goodsManageController = Get.find<GoodsManageController>();

  @override
  void initState() {
    super.initState();
    //获取商品分类
    if (widget.goodsListType == GoodsListType.shelf) {
      _goodsManageController.getEventTypeList("self_sell");
    } else {
      _goodsManageController.getEventTypeList("agent");
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Stack(
      children: [
        Column(
          children: [
            ListSearchBar(goodsListType: widget.goodsListType),
            ListStatusTagBar(goodsListType: widget.goodsListType),
            ListTypeBar(goodsListType: widget.goodsListType),
            Expanded(child: _buildList(context)),
            _buildFooter(context),
          ],
        ),
        _buildMainButton(context),
      ],
    );
  }

  /// 商品列表
  Widget _buildList(BuildContext context) {
    final buildList = {
      GoodsListType.shelf: _buildListOfShelf(context),
      GoodsListType.agent: _buildListOfAgent(context),
    };

    return buildList[widget.goodsListType] ?? const SizedBox.shrink();
  }

  /// 自卖商品列表
  Widget _buildListOfShelf(BuildContext context) {
    return SizeCacheWidget(
      child: DSList<GoodsManageReponseList>.list(
        listController: _goodsManageController.shelfGoodsListController,
        frameRendering: false,
        requestNetworkData: (int index) =>
            _goodsManageController.getShelfGoodsList(index),
        itemBuilder: (item, index) => FrameSeparateWidget(
          index: index,
          placeHolder: Container(
            decoration: BoxDecoration(
                color: DSColors.lightBlue50,
                borderRadius: BorderRadius.circular(16)),
            height: 226,
          ),
          child: GoodsManageItem(goodsItem: item, type: GoodsItemType.shelf),
        ),
      ),
    );
  }

  /// 代理商品列表
  Widget _buildListOfAgent(BuildContext context) {
    final Map<String, Widget> agentListMap = {
      '售卖中': SizeCacheWidget(
        child: DSList<GoodsManageReponseList>.list(
          listController: _goodsManageController.agentGoodsListController,
          frameRendering: false,
          requestNetworkData: (int index) =>
              _goodsManageController.getAgentOnSaleGoodsList(index),
          itemBuilder: (item, index) => FrameSeparateWidget(
            index: index,
            placeHolder: Container(
              decoration: BoxDecoration(
                  color: DSColors.lightBlue50,
                  borderRadius: BorderRadius.circular(16)),
              height: 226,
            ),
            child: GoodsManageItem(
                goodsItem: item,
                type: GoodsItemType.shelf,
                isAgentGoodsTab: true),
          ),
        ),
      ),
      '待发布': SizeCacheWidget(
          child: DSList<AgentManageReponseEntityList>.list(
        listController: _goodsManageController.agentProductController,
        frameRendering: false,
        requestNetworkData: (int index) =>
            _goodsManageController.getAgentWaitSaleGoodsList(index),
        itemBuilder: (item, index) => FrameSeparateWidget(
          index: index,
          placeHolder: Container(
            decoration: BoxDecoration(
                color: DSColors.lightBlue50,
                borderRadius: BorderRadius.circular(16)),
            height: 226,
          ),
          child: GoodsManageItem(
              agentItem: item,
              type: GoodsItemType.agent,
              isAgentGoodsTab: true),
        ),
      ))
    };
    return Obx(() {
      return agentListMap[_goodsManageController.currentTagName.toString()] ??
          Container();
    });
  }

  /// 新增自卖商品或者从货源中选择
  Widget _buildMainButton(BuildContext context) {
    //下边导航高度
    final double safeBottom = MediaQuery.of(context).padding.bottom;

    final Map<GoodsListType, Widget> buttonOfNewMap = {
      GoodsListType.shelf: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: DSColors.black12, blurRadius: 20.0)],
        ),
        padding: EdgeInsets.fromLTRB(0, 12, 0, 12 + safeBottom),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            DSButton(
              size: DSButtonSize.large,
              text: "新增商品",
              type: DSButtonType.primary,
              onPress: () {
                late DSOverlayFutureFunc cancel;
                cancel = DSActionSheet.show(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DSGrid(
                        columnNum: 2,
                        children: [
                          DSGridItem(
                            text: "实体商品",
                            iconWidget: DSImage.asset(
                                "assets/images/goods_manage/product_e.png",
                                width: Get.context!.wbSize.s24,
                                height: Get.context!.wbSize.s24),
                            onPress: () {
                              cancel();
                              _goodsManageController.navRouters('新增实体商品');
                            },
                          ),
                          DSGridItem(
                            text: "虚拟商品",
                            iconWidget: DSImage.asset(
                                "assets/images/goods_manage/product_v.png",
                                width: Get.context!.wbSize.s24,
                                height: Get.context!.wbSize.s24),
                            onPress: () {
                              cancel();
                              _goodsManageController.navRouters('新增虚拟商品');
                            },
                          )
                        ],
                      ),
                    ],
                  ),
                  cancelText: '取消',
                );
              },
            ),
            // _buildActionSheet(),
            DSButton(
              size: DSButtonSize.large,
              text: "货源新建",
              type: DSButtonType.primary,
              onPress: () {
                _goodsManageController.navRouters('从货源中新建');
              },
            )
          ],
        ),
      ),
      GoodsListType.agent: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: DSColors.black12, blurRadius: 20.0)],
        ),
        padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + safeBottom),
        child: DSButton(
          size: DSButtonSize.large,
          text: "前往企业资源广场",
          type: DSButtonType.primary,
          onPress: () {
            _goodsManageController.navRouters('企业货源广场');
          },
        ),
      ),
    };

    final Widget _finalButtonWidget =
        buttonOfNewMap[widget.goodsListType] ?? const SizedBox();

    return Positioned(bottom: 0, left: 0, right: 0, child: _finalButtonWidget);
  }

  /// 尾巴高度
  Widget _buildFooter(BuildContext context) {
    return Container(
      height: 50,
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
