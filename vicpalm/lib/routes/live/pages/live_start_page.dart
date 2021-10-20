import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端直播开始界面
/// 视频列表
/// 短视频录制
/// 直播按钮
@GetXRouteGetPage(name: LivePageKeys.liveStart)
class LiveStartPage extends StatefulWidget {
  ///
  const LiveStartPage({Key? key}) : super(key: key);

  @override
  _LiveStartPageState createState() => _LiveStartPageState();
}

class _LiveStartPageState extends State<LiveStartPage> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
