import 'package:flutter/material.dart';

/// 直播-主播端直播开始界面-视频列表
class LiveStartPageVideoList extends StatefulWidget {
  ///
  const LiveStartPageVideoList({Key? key}) : super(key: key);

  @override
  _LiveStartPageVideoListState createState() => _LiveStartPageVideoListState();
}

class _LiveStartPageVideoListState extends State<LiveStartPageVideoList>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Container();
  }
}
