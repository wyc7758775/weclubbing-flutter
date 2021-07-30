import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

/// create by 韦斌 on 2021/7/30 15:13
/// 说明: 视频名片
@GetXRouteGetPage(name: CardPageKeys.video)
class VideoPage extends StatefulWidget {
  const VideoPage({Key? key}) : super(key: key);

  @override
  _VideoPageState createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("视频名片"),
      ),
    );
  }
}
