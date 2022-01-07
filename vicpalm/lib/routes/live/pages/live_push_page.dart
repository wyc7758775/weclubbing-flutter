import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/live_red_envelope_animation.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_buttom_widgets.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_head_widgets.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_left_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_right_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_start_widgets.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_red_envelope_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:tx_lite_av_sdk/tx_lite_av_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端直播界面
@GetXRouteGetPage(name: LivePageKeys.livePush, binding: LivePushBinding)
class LivePushPage extends GetView<LivePushController> {
  ///
  const LivePushPage({Key? key}) : super(key: key);

  Future<bool> _onWillPop() async {
    controller.closePushRoom();
    return false;
  }

  @override
  Widget build(BuildContext context) {
    controller.subscribeRouter(context);
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            _buildPusher(),
            const LivePushStartWidgets(),
            const LiveRedEnvelopeWidgets(),
            const LivePushHeadWidgets(),
            _buildClose(),
            const LivePushBottomWidgets(),
            LivePushRightWidget(),
            LivePushLeftWidget(),
          ],
        ),
      ),
    );
  }

  /// 画面
  Widget _buildPusher() {
    return TxLiteAvSdkLivePusher(
      controller: controller.pushController,
      listener: controller.pushListener,
      onViewCreated: controller.handleViewCreated,
    );
  }

  Widget _buildClose() {
    return Obx(() {
      final _isPortrait = controller.isPortrait;
      if (!_isPortrait) {
        return const SizedBox.shrink();
      }
      return Positioned(
        top: 0,
        right: 0,
        child: SafeArea(
          left: false,
          top: true,
          right: false,
          bottom: false,
          child: Container(
            margin: const EdgeInsets.only(top: 5, right: 10),
            child: DSTouchable(
              onPress: controller.closePushRoom,
              child: const SizedBox(
                width: 50,
                height: 50,
                child: Icon(
                  Icons.close,
                  size: 24,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
