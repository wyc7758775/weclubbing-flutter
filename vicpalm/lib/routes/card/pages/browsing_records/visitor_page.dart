import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/browsing_records/browsing_records_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/browsing_records/visitor_item_page.dart';
import 'package:flutter/material.dart';

/// 浏览记录-访客
class VisitorPage extends StatefulWidget {
  /// 构造
  const VisitorPage({Key? key}) : super(key: key);

  @override
  _VisitorPageState createState() => _VisitorPageState();
}

class _VisitorPageState extends State<VisitorPage> {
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
            child: const VisitorItemPage(),
          );
        },
      ),
    );
  }
}
