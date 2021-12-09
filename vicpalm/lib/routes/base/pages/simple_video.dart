import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';

/// 简单播放器属性
class SimpleVideoProps {
  /// 构造
  const SimpleVideoProps({
    this.url,
    this.splashUrl,
    this.autoPlay = true,
    this.looping = true,
  });

  ///
  final String? url;

  ///
  final String? splashUrl;

  ///
  final bool autoPlay;

  ///
  final bool looping;
}

/// 简单播放器
@GetXRouteGetPage(name: BasePageKeys.simpleVideo)
class SimpleVideo extends StatefulWidget {
  ///
  const SimpleVideo({Key? key}) : super(key: key);

  /// 创建状态
  @override
  _SimpleVideoState createState() => _SimpleVideoState();
}

class _SimpleVideoState extends State<SimpleVideo> {
  AliPlayerController? _controller;

  String? _splashUrl;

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
    final _props = Get.arguments as SimpleVideoProps;
    _splashUrl = _props.splashUrl;
    if (_props.url == null) {
      return;
    }
    _controller = AliPlayerController(
      playerId: const Uuid().v4(),
      url: _props.url!,
      autoPlay: _props.autoPlay,
      looping: _props.looping,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null) {
      return const SizedBox.shrink();
    }
    final _snapshot = _splashUrl ?? OssHelper.snapshotVideo(_controller!.url);
    return OrientationBuilder(
      builder: (BuildContext context, Orientation orientation) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: Column(
            children: [
              if (_controller != null)
                Container(
                  color: Colors.black,
                  child: AliPlayer(
                    controller: _controller!,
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
