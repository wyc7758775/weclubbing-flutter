import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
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
            const Divider(),
            Expanded(child: _buildList(context))
          ],
        ),
        _buildMainButton(context),
      ],
    );
  }

  final List<Map<String, String>> shelfTagList = [
    {'text': '已发布', 'redNumber': '2', 'key': '自卖已发布'},
    {'text': '已下架', 'redNumber': '2', 'key': '自卖已下架'},
    {'text': '未发布', 'redNumber': '20', 'key': '自卖未发布'},
    {'text': '待审核', 'redNumber': '', 'key': '自卖待审核'}
  ];

  final List<Map<String, String>> agentTagList = [
    {'text': '售卖中', 'redNumber': '2', 'key': '代理售卖中'},
    {'text': '待发布', 'redNumber': '2', 'key': '代理待发布'},
    {'text': '待审核', 'redNumber': '20', 'key': '代理待审核'},
    {'text': '已下架', 'redNumber': '', 'key': '代理已下架'}
  ];

  /// 商品状态tag 已发布 - 已下架 - 未发布 - 待审核
  Widget _buildGoodsStatusTag() {
    return Obx(() {
      final List<Widget> tempTag = [];

      final currentTagList =
          widget.goodsListType == '自卖列表' ? shelfTagList : agentTagList;
      final currentTagType = widget.goodsListType == '自卖列表'
          ? _goodsManageController.shelfGoodsType
          : _goodsManageController.agentGoodsTyep;

      for (final tag in currentTagList) {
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
  Widget _buildList(BuildContext context) {
    if (widget.goodsListType == '自卖列表') {
      return SizeCacheWidget(
        child: DSList<GoodsManageReponseList>.list(
          listController: _goodsManageController.shelfGoodsListController,
          frameRendering: false,
          cacheable: false,
          emptyWidget: const Center(
            child: DSText(data: '数据为空！'),
          ),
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
            child: GoodsManageItem(goodsItem: item, type: 'shelf'),
          ),
        ),
      );
    } else {
      return SizeCacheWidget(
        child: DSList<GoodsManageReponseList>.list(
          listController: _goodsManageController.agentGoodsListController,
          frameRendering: false,
          cacheable: false,
          emptyWidget: const Center(
            child: DSText(data: '数据为空！'),
          ),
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
            child: GoodsManageItem(goodsItem: item, type: 'shelf'),
          ),
        ),
      );
    }
  }

  /// 新增自卖商品或者从货源中选择
  Widget _buildMainButton(BuildContext context) {
    final double safeBottom = MediaQuery.of(context).padding.bottom;
    Widget finalButtonWidget = const SizedBox();

    if (widget.goodsListType == '自卖列表') {
      finalButtonWidget = Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          DSButton(
            size: DSButtonSize.large,
            text: "新增商品",
            type: DSButtonType.primary,
            onPress: () {},
          ),
          DSButton(
            size: DSButtonSize.large,
            text: "货源新建",
            onPress: () {},
          )
        ],
      );
    } else if (widget.goodsListType == '代理列表') {
      finalButtonWidget = DSButton(
        size: DSButtonSize.large,
        text: "前往企业资源广场",
        type: DSButtonType.primary,
        onPress: () {},
      );
    } else if (widget.goodsListType == '货源管理') {
      finalButtonWidget = DSButton(
        size: DSButtonSize.large,
        text: "新建货源",
        type: DSButtonType.primary,
        onPress: () {},
      );
    }
    return Positioned(
        bottom: 0,
        left: 0,
        child: Container(
          color: DSColors.black12,
          padding: EdgeInsets.fromLTRB(16, 12, 16, safeBottom),
          width: MediaQuery.of(context).size.width,
          child: finalButtonWidget,
        ));
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
