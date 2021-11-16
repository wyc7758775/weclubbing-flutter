import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

///
class LivePushStartWidgets extends StatefulWidget {
  ///
  const LivePushStartWidgets({
    Key? key,
  }) : super(key: key);

  @override
  State<LivePushStartWidgets> createState() => _LivePushStartState();
}

class _LivePushStartState extends State<LivePushStartWidgets> {
  /// 开始控制器
  final _startController = Get.find<LiveStartController>();

  /// 推流控制器
  final _pushController = Get.find<LivePushController>();

  ///
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return _buildPushMask();
    });
  }

  /// 开始直播遮罩
  Widget _buildPushMask() {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 13.0, sigmaY: -29.0),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          alignment: Alignment.center,
          child: _pushController.isPushValue == false
              ? DSTouchable(
                  onPress: _onPress,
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
                        _pushController.isPushValue == false &&
                                _pushController.isStartPushValue == false
                            ? "开始直播"
                            : '恢复直播',
                        style: const TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                )
              : null,
        ),
      ),
    );
  }

  void _onPress() {
    if (_startController.pushUrl != '') {
      /// 首先判断是否已经开始推流
      if (_pushController.isStartPushValue == true) {
        /// 判断当前是暂停还是直播中
        if (_pushController.isPushValue == false) {
          /// 恢复推流
          _pushController.resumePush();
          _pushController.isPushValue = true;
        }
      } else {
        /// 开始直播
        _pushController.startPush(_startController.pushUrl);
        _pushController.isPushValue = true;
        _pushController.isStartPushValue = true;
      }
    }
  }
}
