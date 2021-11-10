import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_buttom_widgets.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_right_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/grid/grid.dart';
import 'package:weclubbing_design/widgets/image/image.dart';

export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端直播界面
@GetXRouteGetPage(name: LivePageKeys.livePush)
class LivePushPage extends StatefulWidget {
  ///
  const LivePushPage({Key? key}) : super(key: key);

  @override
  _LivePushPageState createState() => _LivePushPageState();
}

class _LivePushPageState extends State<LivePushPage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      body: Container(
          color: Colors.white,
          child: Column(children: [
            Container(
              color: Colors.orange,
              height: 80,
            ),
            const Expanded(child: LivePushRightWidgets()),
            const LivePushButtomWidgets(),
          ])),
    );
  }
}
