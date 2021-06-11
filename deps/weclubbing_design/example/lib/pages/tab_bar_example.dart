import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/tab_view/tab_view.dart';
import 'package:weclubbing_design/widgets/tab_view/tab_view_item.dart';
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
      textStyle: TextStyle(color: Colors.black, fontSize: 18),
    ),
    const DSTabViewItem(text: 'bb'),
    const DSTabViewItem(text: 'cc'),
  ];

  final _tabs1 = const [
    // TextButton(onPressed: null, child: Text('0')),
    // TextButton(onPressed: null, child: Text('1')),
    // TextButton(onPressed: null, child: Text('2')),
    // TextButton(onPressed: null, child: Text('3')),
    // TextButton(onPressed: null, child: Text('4')),
    // TextButton(onPressed: null, child: Text('5')),
    DSTabViewItem(
      text: 'aa',
      textStyle: TextStyle(color: Colors.black, fontSize: 18),
    ),
    DSTabViewItem(
      text: 'aa',
      textStyle: TextStyle(color: Colors.black, fontSize: 18),
    ),
    // DSTabViewItem(
    //   text: 'aa',
    //   textStyle: TextStyle(color: Colors.black, fontSize: 18),
    // ),
    DSTabViewItem(
      text: 'aaaaaaaa',
      textStyle: TextStyle(color: Colors.black, fontSize: 18),
    ),


  ];

  final _scrollTabs = const [
    TextButton(onPressed: null, child: Text('0')),
    TextButton(onPressed: null, child: Text('1')),
    TextButton(onPressed: null, child: Text('2')),
    TextButton(onPressed: null, child: Text('3')),
    TextButton(onPressed: null, child: Text('4')),
    TextButton(onPressed: null, child: Text('5')),
    TextButton(onPressed: null, child: Text('6')),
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
              controller: _tabController,
              onPress: (int a) {
                _pessd(a);
              },
              children: _tabs1,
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
