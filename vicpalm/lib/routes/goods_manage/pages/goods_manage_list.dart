import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/agent_manage_reponse_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_agent_tag_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_type_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/goods_manage_list_item.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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

  /// 滚动控制
  final ScrollController _scrollController = ScrollController();

  static const _tabs1 = [
    DSTabBarTab(
      text: '水产品',
      // textStyle: TextStyle(color: Colors.white, fontSize: 13),
    ),
    DSTabBarTab(
      text: '智能科技',
      // textStyle: TextStyle(color: Colors.black, fontSize: 13),
    ),
    DSTabBarTab(
      text: '智能科技',
      // textStyle: TextStyle(color: Colors.black, fontSize: 13),
    ),
    DSTabBarTab(
      text: '其他',
      // textStyle: TextStyle(color: Colors.black, fontSize: 13),
    ),
  ];

  @override
  void initState() {
    super.initState();
    //获取商品分类
    _goodsManageController.getEventTypeList("self_sell");
    _goodsManageController.getEventTypeList("agent");
  }

  @override
  void dispose() {
    super.dispose();
  }

  ///选择分类
  void selectTagItem(int index) {
    if (widget.goodsListType == '自卖列表') {
      _goodsManageController.eventTabTagSelectIndex = index;
    }else if (widget.goodsListType == '自卖列表') {
      _goodsManageController.agentTabTagSelectIndex = index;
    }else {
      _goodsManageController.productTabTagSelectIndex = index;
    }
    // //返回到顶部时执行动画
    // final double offset = index * (72 + 12);
    // _scrollController.animateTo(offset,
    //     duration: const Duration(milliseconds: 200), curve: Curves.ease);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Stack(
      children: [
        Column(
          children: [
            _buildSearchRow(context),
            _buildGoodsStatusTag(context),
            _buildGoodsTypeTag(context),
            Expanded(child: _buildList(context)),
            _buildFooter(context),
          ],
        ),
        _buildMainButton(context),
      ],
    );
  }

  ///搜索栏
  Widget _buildSearchRow (BuildContext context) {
    return DSSearchTheme(
      data: DSSearchThemeData(
        backgroundColor: DSColors.color_EE,
        color: Colors.transparent,
      ),
      child: DSSearch(
        placeholder: "请输入搜索关键字...",
        value: _goodsManageController.keyword,
        showClear: true,
        onChange: (value) {
          _goodsManageController.keyword = value;
        },
        actions: [
          Obx(() {
            return DSTouchable(
                onPress: () {
                },
                child: SizedBox(
                  width: 50,
                  child: Center(
                    child: Text(
                      _goodsManageController.keyword.isEmpty ? "取消" : "搜索",
                      style: TextStyle(color: DSColors.black9),
                    ),
                  ),
                ));
          })
        ],
        showIcon: true,
      ),
    );
  }

  /// 商品状态tag 已发布 - 已下架 - 未发布 - 待审核
  Widget _buildGoodsStatusTag(BuildContext context) {
    return Obx(() {
      final List<Widget> tempTag = [];

      final tags = {
        '自卖列表': _goodsManageController.shelfTagList,
        '代理列表': _goodsManageController.agentTagList,
        '货源管理': _goodsManageController.productTagList,
      };

      final tagType = {
        '自卖列表': _goodsManageController.shelfGoodsType,
        '代理列表': _goodsManageController.agentGoodsType,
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
              alignment: Alignment.center,
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                tag['text'] ?? "",
                style: (currentTagType == tag['key']
                    ? context.t18.fw600.color_27292b(context)
                    : context.t14.color_858c96(context)),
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

  ///
  Widget _buildTagItem(BuildContext context, String text, String code, int index) {
    return Obx(() {
      bool isSelect = false;
      if (widget.goodsListType == '自卖列表') {
        isSelect = _goodsManageController.eventTabTagSelectIndex == index;
      }else if (widget.goodsListType == '自卖列表') {
        isSelect = _goodsManageController.agentTabTagSelectIndex == index;
      }else {
        isSelect = _goodsManageController.productTabTagSelectIndex == index;
      }
      return DSTouchable(
        onPress: () {
          selectTagItem(index);
        },
        child: Container(
          alignment: Alignment.center,
          constraints: const BoxConstraints(minWidth: 72),
          padding: const EdgeInsets.symmetric(
              horizontal: 10),
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
              color: isSelect ? context.color_2e6dff : context.color_white,
              borderRadius: const BorderRadius.all(Radius.circular(22))),
          child: Text(
            text,
              style: isSelect ? context.t12.color_white(context) : context.t12.color_27292b(context),
          ),
        ),
      );
    });
  }

    /// 商品类型tag
  Widget _buildGoodsTypeTag(BuildContext context) {
    return Obx(() {
      List tabList = <dynamic>[];
      if (_goodsManageController.curTabType == 'event') {
        if (widget.goodsListType == '自卖列表') {
          tabList = _goodsManageController.selfGoodsTypeListData;
        }else {
          tabList = _goodsManageController.agentGoodsTypeListData;
        }
      }else if (_goodsManageController.curTabType == 'agent') {
        tabList = _goodsManageController.agentTagListData;
      }else if (_goodsManageController.curTabType == 'product') {
        tabList = _goodsManageController.productTypeListData;
      }

      final childrenTab = <Widget>[];
      if (tabList.isEmpty) {
        return Container();
      } else {
        for (var i = 0; i < tabList.length; i++) {
          if (_goodsManageController.curTabType == 'event') {
            EventTypesTypeList item = tabList[i] as EventTypesTypeList;
            if (item.name != null && item.code != null) {
              childrenTab.add(_buildTagItem(context, item.name!, item.code!, i));
            }
          }else if (_goodsManageController.curTabType == 'agent') {
            ProductAgentTagListEntity item = tabList[i] as ProductAgentTagListEntity;
            childrenTab.add(_buildTagItem(context, item.name!, item.code!, i));
          }else if (_goodsManageController.curTabType == 'product') {
            ProductTypeTypeList item = tabList[i] as ProductTypeTypeList;
            childrenTab.add(_buildTagItem(context, item.name!, item.code!, i));
          }
        }
      }
      _tabController = TabController(length: tabList.length, vsync: this);
      return Container(
        width: 343,
        height: 28,
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          controller: _scrollController,
          child: Row(
            children: childrenTab,
          ),
        ),
      );
    });
  }

  /// 商品列表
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
    //下边导航高度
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
          padding: EdgeInsets.fromLTRB(0, 12, 0, 12 + safeBottom),
          width: MediaQuery.of(context).size.width,
          child: _finalButtonWidget,
        ));
  }

  /// 尾巴高度
  Widget _buildFooter(BuildContext context) {
    return Container(
      height: 24+15,
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
