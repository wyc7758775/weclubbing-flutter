import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/browsing_records_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/browsing_records/browse_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/browsing_records/visitor_page.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/browsing_records_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// 浏览记录

@GetXRouteGetPage(
  name: CardPageKeys.browsingRecords,
  binding: BrowsingRecordsBinding,
)
class BrowsingRecordsPage extends StatefulWidget {
  /// 构造函数
  const BrowsingRecordsPage({Key? key}) : super(key: key);

  @override
  _BrowsingRecordsPageState createState() => _BrowsingRecordsPageState();
}

class _BrowsingRecordsPageState extends State<BrowsingRecordsPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: DSColors.white,
          iconTheme: const IconThemeData(
            color: Colors.black,
          ),
          title: const DSText(
            data: "浏览记录",
            style: TextStyle(
              fontSize: 16,
            ),
          ),
          bottom: TabBar(
            labelColor: DSColors.color_5ABDFF,
            indicatorColor: DSColors.color_5ABDFF,
            unselectedLabelColor: DSColors.black,
            tabs: const [
              Tab(
                text: "浏览",
              ),
              Tab(
                text: "访客",
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            BrowsePage(),
            VisitorPage(),
          ],
        ),
      ),
    );
  }
}
