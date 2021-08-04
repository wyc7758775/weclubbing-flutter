import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/browse_records_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/browse_records_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

/// 浏览记录
@GetXRouteGetPage(
    name: UserPageKeys.browseRecordsPage, binding: BrowseRecordsBinding)
class BrowseRecords extends StatefulWidget {
  ///
  const BrowseRecords({Key? key}) : super(key: key);

  @override
  _BrowseRecordsState createState() => _BrowseRecordsState();
}

class _BrowseRecordsState extends State<BrowseRecords>
    with SingleTickerProviderStateMixin {
  final _controller = Get.find<BrowseRecordsController>();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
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
