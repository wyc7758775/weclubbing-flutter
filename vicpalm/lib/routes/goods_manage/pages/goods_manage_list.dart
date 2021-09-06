import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/goods_manage_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tab_view/tab_view.dart';
import 'package:weclubbing_design/widgets/tab_view/tab_view_item.dart';

/// 商品列表
class GoodsManageList extends StatefulWidget {
  ///
  const GoodsManageList({Key? key, required this.goodsListType})
      : super(key: key);

  /// 当前是哪个列表的当中 自卖列表列表 - 代理商品列表
  final String goodsListType;

  @override
  _GoodsManageListState createState() => _GoodsManageListState();
}

class _GoodsManageListState extends State<GoodsManageList>
    with TickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late TabController _tabController;

  /// 控制器
  final _goodsManageController = Get.put(GoodsManageController());

  static const _tabs1 = [
    DSTabViewItem(
      text: '水产品',
      textStyle: TextStyle(color: Colors.white, fontSize: 13),
    ),
    DSTabViewItem(
      text: '智能科技',
      textStyle: TextStyle(color: Colors.black, fontSize: 13),
    ),
    DSTabViewItem(
      text: '智能科技',
      textStyle: TextStyle(color: Colors.black, fontSize: 13),
    ),
    DSTabViewItem(
      text: '其他',
      textStyle: TextStyle(color: Colors.black, fontSize: 13),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs1.length, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Stack(
      children: [
        Column(
          children: [
            _buildGoodsStatusTag(),
            const SizedBox(height: 8),
            _buildGoodsTypeTag(),
            const SizedBox(
              height: 16,
            ),
            Expanded(child: _buildList(context))
          ],
        ),
        _buildMainButton(context),
      ],
    );
  }

  /// 商品状态tag 已发布 - 已下架 - 未发布 - 待审核
  Widget _buildGoodsStatusTag() {
    return Obx(() {
      final List<Widget> tempTag = [];

      final tags = {
        '自卖列表': _goodsManageController.shelfTagList,
        '代理列表': _goodsManageController.agentTagList,
        '货源管理': _goodsManageController.productTagList,
      };

      final tagType = {
        '自卖列表': _goodsManageController.shelfGoodsType,
        '代理列表': _goodsManageController.agentGoodsTyep,
        '货源管理': _goodsManageController.productType,
      };

      final currentTagList = tags[widget.goodsListType];

      final currentTagType = tagType[widget.goodsListType];

      for (final tag in currentTagList!) {
        tempTag.add(DSTouchable(
            onPress: () {
              _goodsManageController.getTestGoodsList(key: tag['key']);
            },
            child: Container(
              padding: const EdgeInsets.fromLTRB(8, 16, 8, 16),
              child: DSText(
                data: tag['text'],
                style: TextStyle(
                    fontSize: currentTagType == tag['key']
                        ? CustomTheme.fontSize18
                        : CustomTheme.fontSize13),
              ),
            )));
      }

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: tempTag,
        ),
      );
    });
  }

  /// 商品类型tag
  Widget _buildGoodsTypeTag() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: DSTabView(
        controller: _tabController,
        scroll: true,
        indicatorHeight: 28,
        bubble: true,
        // rightText: '更多',
        rightOnPress: () {
          // print('右侧被点击');
        },
        children: _tabs1,
      ),
    );
  }

  /// 商品列表
  // todo: 这里处理得是在太糟糕了。但是对于Obx运用还不够明白，一时间不知道怎么处理好一些。这里最大的问题是类型变化，在这里怎么让DSList的<>中类型能够自动变化
  Widget _buildList(BuildContext context) {
    final buildList = {
      '自卖列表': _buildListOfShlef(context),
      '代理列表': _buildListOfAgent(context),
      '货源管理': _buildListOfProduct(context)
    };

    return buildList[widget.goodsListType] ?? const SizedBox.shrink();
  }

  /// 自卖商品列表
  Widget _buildListOfShlef(BuildContext context) {
    return SizeCacheWidget(
      child: DSList<GoodsManageReponseList>.list(
        listController: _goodsManageController.shelfGoodsListController,
        frameRendering: false,
        cacheable: false,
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
          cacheable: false,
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
            child: GoodsManageItem(goodsItem: item, type: GoodsItemType.shelf),
          ),
        ),
      ),
      '待发布': SizeCacheWidget(
          child: DSList<AgentManageReponseEntityList>.list(
        listController: _goodsManageController.agentProductController,
        frameRendering: false,
        cacheable: false,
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
          child: GoodsManageItem(agentItem: item, type: GoodsItemType.agent),
        ),
      ))
    };
    return Obx(() {
      return agentListMap[_goodsManageController.currentTagName.toString()] ??
          Container();
    });
  }

  /// 货源商品列表
  Widget _buildListOfProduct(BuildContext context) {
    return SizeCacheWidget(
        child: DSList<ProductManageReponseList>.list(
      listController: _goodsManageController.productListContoller,
      frameRendering: false,
      cacheable: false,
      requestNetworkData: (int index) =>
          _goodsManageController.getStoreProductList(index),
      itemBuilder: (item, index) => FrameSeparateWidget(
        index: index,
        placeHolder: Container(
          decoration: BoxDecoration(
              color: DSColors.lightBlue50,
              borderRadius: BorderRadius.circular(16)),
          height: 226,
        ),
        child: GoodsManageItem(productItem: item, type: GoodsItemType.product),
      ),
    ));
  }

  /// 新增自卖商品或者从货源中选择
  Widget _buildMainButton(BuildContext context) {
    final double safeBottom = MediaQuery.of(context).padding.bottom;

    final Map<String, Widget> buttonOfNewMap = {
      '自卖列表': Row(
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
                          icon: DSIcons.photoO,
                          onPress: () {
                            cancel();
                            _goodsManageController.navRouters('新增实体商品');
                          },
                          onLongPress: () {
                            cancel();
                            _goodsManageController.navRouters('新增实体商品');
                          },
                        ),
                        DSGridItem(
                          text: "虚拟商品",
                          icon: DSIcons.photoO,
                          onPress: () {
                            cancel();
                            _goodsManageController.navRouters('新增虚拟商品');
                          },
                          onLongPress: () {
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
            onPress: () {
              _goodsManageController.navRouters('从货源中新建');
            },
          )
        ],
      ),
      '代理列表': DSButton(
        size: DSButtonSize.large,
        text: "前往企业资源广场",
        type: DSButtonType.primary,
        onPress: () {
          _goodsManageController.navRouters('企业货源广场');
        },
      ),
      '货源管理': DSButton(
        size: DSButtonSize.large,
        text: "新建货源",
        type: DSButtonType.primary,
        onPress: () {},
      ),
    };

    final Widget _finalButtonWidget =
        buttonOfNewMap[widget.goodsListType.toString()] ?? const SizedBox();

    return Positioned(
        bottom: 0,
        left: 0,
        child: Container(
          decoration: BoxDecoration(
            boxShadow: [BoxShadow(color: DSColors.black12, blurRadius: 20.0)],
          ),
          padding: EdgeInsets.fromLTRB(16, 12, 16, safeBottom),
          width: MediaQuery.of(context).size.width,
          child: _finalButtonWidget,
        ));
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
