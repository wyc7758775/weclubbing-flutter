import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

@GetXRouteGetPage(name: LivePageKeys.playVoid)

///  播发页
class PlayVoid extends StatefulWidget {
  ///  构造
  const PlayVoid({Key? key}) : super(key: key);

  @override
  _PlayVoidState createState() => _PlayVoidState();
}

class _PlayVoidState extends State<PlayVoid> {
  ///
  AliPlayerController? aliPlayerController;

  ///  地址
  final url = Get.parameters["url"] ?? "";

  var _snapshot = "";

  @override
  void initState() {
    super.initState();
    aliPlayerController ??= AliPlayerController(
      playerId: url,
      url: url,
      autoPlay: true,
      looping: true,
    );
    _snapshot = OssHelper.snapshotVideo(aliPlayerController!.url);
  }

  @override
  void dispose() {
    aliPlayerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: AliPlayer(
        controller: aliPlayerController!,
        // showControls: false,
        deviceOrientationsOnEnterFullScreen: const [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ],
        deviceOrientationsAfterFullScreen: const [
          DeviceOrientation.portraitUp,
        ],
        firstFrameImage: _snapshot,
      ),
    );
  }
}
