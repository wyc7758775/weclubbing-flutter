import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/goods_manage_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/goods_manage_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tab_view/tab_view.dart';
import 'package:weclubbing_design/widgets/tab_view/tab_view_item.dart';

// todo: 自卖商品列表和代理商品列表切换会自动触动刷新操作
/// 商品列表
@GetXRouteGetPage(
    name: GoodsManagePageKeys.shelfGoodsManage, binding: GoodsManageBinding)
class GoodsManageList extends StatefulWidget {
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
            Expanded(
              child: _buildList(context),
            )
          ],
        ),
        _buildMainButton(context),
      ],
    );
  }

  final List<Map<String, String>> tagList = [
    {'text': '已发布', 'redNumber': '2'},
    {'text': '已发布', 'redNumber': '2'},
    {'text': '未发布', 'redNumber': '20'},
    {'text': '待审核', 'redNumber': ''}
  ];

  /// 商品状态tag 已发布 - 已下架 - 未发布 - 待审核
  Widget _buildGoodsStatusTag() {
    final List<Widget> tempTag = [];
    for (final tag in tagList) {
      tempTag.add(Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
        child: DSText(
          data: tag['text'],
        ),
      ));
    }

    return Row(
      children: tempTag,
    );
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
    return DSList<GoodsManageReponseList>.list(
        frameRendering: false,
        cacheable: false,
        requestNetworkData: (int index) =>
            _goodsManageController.getShelfGoodsList(index, '自卖商品'),
        itemBuilder: (item, index) {
          return GoodsManageItem(
            goodsItem: item,
          );
        });
  }

  /// 新增自卖商品或者从货源中选择
  Widget _buildMainButton(BuildContext context) {
    final double safeBottom = MediaQuery.of(context).padding.bottom;
    return Positioned(
        bottom: 0,
        left: 0,
        child: Container(
          color: DSColors.black12,
          padding: EdgeInsets.fromLTRB(0, 12, 0, safeBottom + 12),
          width: MediaQuery.of(context).size.width,
          child: Row(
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
                text: "从货源中新建",
                onPress: () {},
              )
            ],
          ),
        ));
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
