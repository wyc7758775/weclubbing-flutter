import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/tab_view/tab_view.dart';
import 'package:weclubbing_design/widgets/tab_view/tab_view_item.dart';
// import 'package:weclubbing_design_example/';
import 'package:weclubbing_design_example/constants/page_keys.dart';

/// 样式
mixin TabBarExampleStyles {
  // ///
  // DSViewStyles get containerStyles => DSViewStyles(
  //       width: double.infinity,
  //       flexDirection: DSViewStylesFlexDirection.column,
  //     );
}

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetTabBarExample)
class TabBarExample extends StatefulWidget {
  @override
  _TabBarExampleState createState() => _TabBarExampleState();
}

///
class _TabBarExampleState extends State<TabBarExample>
    with TabBarExampleStyles, TickerProviderStateMixin {
  late TabController _tabController;
  late TabController _scrollTabController;

  final _tabs = [
    const DSTabViewItem(
      text: 'aa',
    ),
    const DSTabViewItem(
      text: 'bb',
    ),
    const DSTabViewItem(
      text: 'cc',
    ),
    const DSTabViewItem(
      text: 'dd',
    ),
    const DSTabViewItem(
      text: 'ee',
    ),
    const DSTabViewItem(
      text: 'ff',
    ),
  ];

  final _tabs1 = const [
    DSTabViewItem(
      text: 'aa',
      textStyle: TextStyle(color: Colors.black, fontSize: 25),
    ),
    DSTabViewItem(
      text: 'aa',
      textStyle: TextStyle(color: Colors.black, fontSize: 25),
    ),
    DSTabViewItem(
      text: 'aa',
      textStyle: TextStyle(color: Colors.black, fontSize: 25),
    ),
    DSTabViewItem(
      text: 'aaaaaaaa',
      textStyle: TextStyle(color: Colors.black, fontSize: 25),
    ),
    DSTabViewItem(
      text: 'aaaaaaaa',
      textStyle: TextStyle(color: Colors.black, fontSize: 25),
    ),
    DSTabViewItem(
      text: 'aaaaaaaa',
      textStyle: TextStyle(color: Colors.black, fontSize: 25),
    ),
    DSTabViewItem(
      text: 'aaaaaaaa',
      textStyle: TextStyle(color: Colors.black, fontSize: 25),
    ),
    DSTabViewItem(
      text: 'aaaaaaaa',
      textStyle: TextStyle(color: Colors.black, fontSize: 25),
    ),
  ];

  @override
  void initState() {
    _tabController = TabController(length: _tabs1.length, vsync: this);
    _scrollTabController = TabController(length: _tabs.length, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    // Called when this object is removed from the tree permanently.
    _tabController.dispose();
    _scrollTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('标签'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Text('基础样式固定数目'),
            DSTabView(
              controller: _scrollTabController,
              onPress: (a) {
                print(a);
              },
              children: _tabs,
            ),
            const Text('可滚动,自定义文字样式'),
            DSTabView(
              onPress: (int a) {
                _pessd(a);
              },
              controller: _tabController,
              scroll: true,
              children: _tabs1,
            ),
            const Text('自定义右侧组件'),
            DSTabView(
              controller: _tabController,
              scroll: true,
              rightText: '更多',
              rightOnPress: () {
                print('右侧被点击');
              },
              children: _tabs1,
            ),
            const Text('右侧组件可点击'),
            DSTabView(
              enableRightArrows: true,
              controller: _tabController,
              scroll: true,
              onPress: (a) {
                print(a);
              },
              rightOnPress: () {
                print('箭头被点击');
              },
              children: _tabs1,
            ),
            // DStt('aaa'),
          ],
        ),
      ),
      bottomNavigationBar: DSTabView(
        controller: _scrollTabController,
        children: _tabs,
      ),
    );
  }

  void _pessd(int a) {
    print(a);
  }
}
