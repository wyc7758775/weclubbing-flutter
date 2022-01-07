import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

import '../live_red_envelope_animation.dart';

/// 直播遮罩
class LivePushStartWidgets extends GetView<LivePushController> {
  ///
  const LivePushStartWidgets({Key? key}) : super(key: key);

  ///
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final _isStartPush = controller.isStartPushValue;
      final _isPush = controller.isPushOrPauseValue;
      final _content = _buildContent(_isStartPush);
      if (_isStartPush && _isPush) {
        return const SizedBox.shrink();
      }
      return Stack(
        children: [
          ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 13.0, sigmaY: -29.0),
            ),
          ),
          _content
        ],
      );
    });
  }

  Widget _buildContent(bool started) {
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
            DSImage.asset(
              'assets/images/live/live_anchor_footage_112.png',
              width: 112,
              height: 112,
            ),
            Text(
              !started ? '开始直播' : '恢复直播',
              style: const TextStyle(
                fontSize: 22,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
