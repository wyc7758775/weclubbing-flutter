import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/browsing_records/browsing_records_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/browsing_records/browse_item_page.dart';
import 'package:flutter/material.dart';

/// 浏览视图
class BrowsePage extends StatefulWidget {
  ///构造
  const BrowsePage({Key? key}) : super(key: key);

  @override
  _BrowsePageState createState() => _BrowsePageState();
}

class _BrowsePageState extends State<BrowsePage> {
  /// 控制器
  final _browsingRecordsController = Get.find<BrowsingRecordsController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.orange,
      child: ListView.builder(
        itemCount: 10,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: const BrowseItemPage(),
          );
        },
      ),
    );
  }
}
