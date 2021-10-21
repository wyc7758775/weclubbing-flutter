import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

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
    return Container();
  }
}
