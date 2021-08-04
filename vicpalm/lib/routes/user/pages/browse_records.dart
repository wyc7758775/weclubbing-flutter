import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/browse_records_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/browse_records_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 浏览记录
@GetXRouteGetPage(
    name: UserPageKeys.browseRecordsPage, binding: BrowseRecordsBinding)
class BrowseRecords extends GetView<BrowseRecordsController> {
  const BrowseRecords({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      action: [
        DSTouchable(
            child: DSText(
          data: "一键清空",
          style: TextStyle(fontSize: 12, color: DSColors.black3),
        ))
      ],
      appBarColor: DSColors.white,
      titleLabel: "浏览记录",
      titleStyle: TextStyle(color: DSColors.black),
      leadingColor: DSColors.black,
      brightness: Brightness.light,
      body: SafeArea(
        child: Column(
          children: [
            getTab(),
            Expanded(
              child: MediaQuery.removePadding(
                removeTop: true,
                removeBottom: true,
                context: context,
                child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (BuildContext context, int index) {
                    return Container();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getTab() {
    return Container();
  }
}
//
//
// class BrowseRecords extends StatefulWidget {
//   ///
//   const BrowseRecords({Key? key}) : super(key: key);
//
//   @override
//   _BrowseRecordsState createState() => _BrowseRecordsState();
// }
//
// class _BrowseRecordsState extends State<BrowseRecords>
//     with SingleTickerProviderStateMixin {
//   final _controller = Get.find<BrowseRecordsController>();
//
//
// }
