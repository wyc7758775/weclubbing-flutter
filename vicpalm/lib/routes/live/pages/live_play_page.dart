import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-用户端-播放界面
@GetXRouteGetPage(name: LivePageKeys.livePlay, binding: LivePlayBinding)
class LivePlayPage extends StatefulWidget {
  ///
  const LivePlayPage({Key? key}) : super(key: key);

  @override
  _LivePlayPageState createState() => _LivePlayPageState();
}

class _LivePlayPageState extends State<LivePlayPage> {
  AliPlayerController? _controller;

  @override
  void initState() {
    initializePlayer();
    super.initState();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> initializePlayer() async {
    _controller = AliPlayerController(
      // url:
      //     'https://alivc-demo-vod.aliyuncs.com/6b357371ef3c45f4a06e2536fd534380/53733986bce75cfc367d7554a47638c0-fd.mp4',
      // url:
      //     'https://assets.mixkit.co/videos/preview/mixkit-daytime-city-traffic-aerial-view-56-large.mp4',
      url:
          'https://oss.vicpalm.com/upload/merchant/event/2019/07/16/15/32/56/9996_dFBZ5L.mp4',
      // url: 'rtmp://txnsd.vicpalm.com/live/tx_107774588551169',
      autoPlay: true,
      looping: true,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final _snapshot = OssHelper.snapshotVideo(_controller!.url);
    return OrientationBuilder(
      builder: (BuildContext context, Orientation orientation) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: Column(
            children: [
              if (_controller != null)
                Container(
                  color: Colors.black,
                  // width: width,
                  // height: height,
                  child: AliPlayer(
                    controller: _controller!,
                    // showControls: false,
                    overlay: Container(
                      width: 100,
                      height: 100,
                      color: Colors.red,
                    ),
                    deviceOrientationsOnEnterFullScreen: const [
                      DeviceOrientation.landscapeLeft,
                      DeviceOrientation.landscapeRight,
                    ],
                    deviceOrientationsAfterFullScreen: const [
                      DeviceOrientation.portraitUp,
                    ],
                    firstFrameImage: _snapshot,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
