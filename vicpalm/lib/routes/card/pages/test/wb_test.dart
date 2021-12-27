import 'package:com_weclubbing_vicpalm/routes/card/pages/test/test.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/scan/page/qr_code_page.dart';
import 'package:flutter/material.dart';

/// 测试页
class WbTest extends StatefulWidget {
  /// 测试页
  const WbTest({Key? key}) : super(key: key);

  @override
  _WbTestState createState() => _WbTestState();
}

class _WbTestState extends State<WbTest> {
  Widget getNes() {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return [
          SliverToBoxAdapter(
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 200,
              color: Colors.red,
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 200,
              color: Colors.green,
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 200,
              color: Colors.red,
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 200,
              color: Colors.deepOrange,
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 200,
              color: Colors.indigo,
            ),
          ),
          // SliverToBoxAdapter(
          //   child: Container(
          //     height: 48,
          //     color: Colors.black,
          //     child: const TabBar(tabs: [
          //       Tab(
          //         text: "标题1",
          //       ),
          //       Tab(
          //         text: "标题2",
          //       ),
          //       Tab(
          //         text: "标题3",
          //       ),
          //       Tab(
          //         text: "标题4",
          //       ),
          //     ]),
          //   ),
          // )
        ];
      },
      body: getTabBar(),
    );
  }

  Widget getTabBar() {
    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          Flexible(
            child: Container(
              height: 48,
              color: Colors.black,
              child: const TabBar(tabs: [
                Tab(
                  text: "标题1",
                ),
                Tab(
                  text: "标题2",
                ),
                Tab(
                  text: "标题3",
                ),
                Tab(
                  text: "标题4",
                ),
              ]),
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                Container(
                  height: 1000,
                  color: Colors.blue,
                ),
                Container(
                  height: 1000,
                  color: Colors.red,
                ),
                Container(
                  height: 1000,
                  color: Colors.yellow,
                ),
                Container(
                  height: 1000,
                  color: Colors.black,
                ),
                // getNotScroll(),
                // getListView(),
                // getCustomerScrollView(),
                // getScrollView(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "组件测试页",
      // body: SimplePlayback(),
      body: Container(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        child: getNes(),
      ),
    );
  }
}
