import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端-预播管理
@GetXRouteGetPage(name: LivePageKeys.livePushPrepare, binding: LivePushBinding)
class LivePushPrepareManagePage extends StatefulWidget {
  ///
  const LivePushPrepareManagePage({Key? key}) : super(key: key);

  @override
  _LivePushPrepareManagePageState createState() =>
      _LivePushPrepareManagePageState();
}

class _LivePushPrepareManagePageState extends State<LivePushPrepareManagePage>
    with WidgetsBindingObserver {
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DSNavBar(
        titleText: '预播管理',
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Container(
      child: Column(
        children: const [
          SizedBox(
            width: 60,
          ),
        ],
      ),
    );
  }
}
