import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

import '../live_red_envelope_animation.dart';

/// 红包动画
class LiveRedEnvelopeWidgets extends GetView<LivePushController> {
  ///
  const LiveRedEnvelopeWidgets({Key? key}) : super(key: key);

  ///
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.liveRedEnvelopeAnimationStr == '') {
        return const SizedBox.shrink();
      }
      return Stack(
        children: [
          ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 13.0, sigmaY: -29.0),
            ),
          ),
          _buildContent()
        ],
      );
    });
  }

  Widget _buildContent() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      alignment: Alignment.center,
      child: DSTouchable(
        onPress: controller.togglePush,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            LiveRedEnvelopeAnimation(
                w: 312,
                h: 325,
                entry: ImagesAnimationEntry(
                    1, 10, controller.liveRedEnvelopeAnimationStr)),
          ],
        ),
      ),
    );
  }
}
