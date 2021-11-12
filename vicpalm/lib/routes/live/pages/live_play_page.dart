import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_play_controller.dart';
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
  ///
  AliPlayerController? aliPlayerController;

  final controller = Get.find<LivePlayController>();

  ///  直播间id
  final roomId = Get.parameters["id"] == null ? "" : Get.parameters["id"]!;

  @override
  void initState() {
    controller.url =
        Get.parameters["url"] == null ? "" : Get.parameters["url"]!;
    if (controller.url == "") {
      controller
          .getUrl(chatroomId: roomId)
          .then((value) => controller.url = value);
    }
    super.initState();
  }

  @override
  void dispose() {
    aliPlayerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.url != "") {
        aliPlayerController = AliPlayerController(
          url: controller.url,
          autoPlay: true,
          looping: true,
        );
        final _snapshot = OssHelper.snapshotVideo(aliPlayerController!.url);
        return OrientationBuilder(
          builder: (BuildContext context, Orientation orientation) {
            return Scaffold(
              resizeToAvoidBottomInset: false,
              body: Column(
                children: [
                  if (aliPlayerController != null)
                    Container(
                      color: Colors.black,
                      // width: width,
                      // height: height,
                      child: AliPlayer(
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
                        overlay: Expanded(child: getStack()),
                      ),
                    ),
                ],
              ),
            );
          },
        );
      }
      return Container();
    });
  }

  ///  遮罩层
  Widget getStack() {
    return Stack(
      children: [
        Positioned(
            top: 12 + MediaQuery.of(context).padding.top,
            left: 12,
            child: Container(
              height: 40,
              color: Colors.black.withOpacity(0.5),
            ))
      ],
    );
  }
}
