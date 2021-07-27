import 'package:com_weclubbing_vicpalm/routes/goods_manage/pages/goods_manage_list_item.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tab_view/tab_view.dart';
import 'package:weclubbing_design/widgets/tab_view/tab_view_item.dart';

/// 商品列表
class GoodsManageList extends StatefulWidget {
  /// 初始化
  const GoodsManageList({Key? key}) : super(key: key);

  @override
  _GoodsManageListState createState() => _GoodsManageListState();
}

class _GoodsManageListState extends State<GoodsManageList>
    with TickerProviderStateMixin {
  late TabController _tabController;

  static const _tabs1 = [
    DSTabViewItem(
      text: '水产品',
      textStyle: TextStyle(color: Colors.black, fontSize: 13),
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
      text: 'aa',
      textStyle: TextStyle(color: Colors.black, fontSize: 13),
    ),
    DSTabViewItem(
      text: '其他',
      textStyle: TextStyle(color: Colors.black, fontSize: 13),
    ),
  ];

  @override
  void initState() {
    _tabController = TabController(length: _tabs1.length, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    // Called when this object is removed from the tree permanently.
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildGoodsStatusTag(),
        _buildGoodsTypeTag(),
        _buildList(context),
        _buildMainButton(),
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
    tagList.forEach((element) {
      tempTag.add(Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
        child: DSText(
          data: element['text'],
        ),
      ));
    });
    return Row(
      children: tempTag,
    );
  }

  /// 商品类型tag
  Widget _buildGoodsTypeTag() {
    return DSTabView(
      controller: _tabController,
      scroll: true,
      indicatorHeight: 28,
      // bubble: true,
      rightText: '更多',
      rightOnPress: () {
        // print('右侧被点击');
      },
      children: _tabs1,
    );
  }

  /// 商品列表
  Widget _buildList(BuildContext context) {
    return Expanded(
        child: ListView.builder(
      // itemCount: 60,
      shrinkWrap: true,
      // itemExtent: 30.0,
      itemBuilder: (BuildContext context, int index) {
        return const GoodsManageItem();
      },
    ));
  }

  /// 新增自卖商品或者从货源中选择
  Widget _buildMainButton() {
    return Positioned(
        top: 144,
        left: 0,
        child: Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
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
}
