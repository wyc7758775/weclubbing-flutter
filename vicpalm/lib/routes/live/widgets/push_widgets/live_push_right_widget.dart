import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/widget/share.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

import 'live_push_more_widget.dart';

final List<Map<String, String>> _controlsArr = [
  {'text': '刷新弹幕', 'image': 'assets/images/live/host_icon-refresh.png'},
  {'text': '镜头', 'image': 'assets/images/live/live_switch_lens.png'},
  {'text': '分享', 'image': 'assets/images/live/live_icon_share.png'},
  {'text': '更多功能', 'image': 'assets/images/live/live_icon_more.png'}
];

///
class LivePushRightWidget extends GetView<LivePushController> {
  ///
  LivePushRightWidget({Key? key}) : super(key: key);

  /// 用户信息控制器
  final _userController = Get.find<UserController>();

  final _liveStartController = Get.find<LiveStartPushController>();

  ///
  @override
  Widget build(BuildContext context) {
    final _slivers = <Widget>[];
    for (var i = 0; i < _controlsArr.length; i++) {
      _slivers.add(Column(
        children: [
          DSTouchable(
            onPress: () => _onPress(i),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: DSImage.asset(
                    _controlsArr[i]['image'] ?? '',
                    width: 36,
                    height: 36,
                  ),
                ),
                const SizedBox(
                  height: 4,
                ),
                Text(
                  _controlsArr[i]['text'] ?? '',
                  style: CustomTheme.caption2.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
        ],
      ));
    }

    return Positioned(
      bottom: 72,
      right: 0,
      child: SafeArea(
        left: false,
        top: false,
        right: false,
        bottom: true,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          margin: const EdgeInsets.only(right: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: _slivers,
          ),
        ),
      ),
    );
  }

  void _onPress(int index) {
    DebounceHelper.debounce('LivePushRight', () async {
      switch (index) {
        // 刷新弹幕
        case 0:
          break;
        // 镜头
        case 1:
          controller.pushController.switchCamera();
          break;
        // 分享
        case 2:
          Share.shareLive(
            liveMerchantInfo: _liveStartController.merchantInfo,
            chatroomInfo: _liveStartController.chatroomInfo,
            merchantCode: _userController.userInfo.merchantCode ?? '',
          );
          break;
        // 更多功能
        case 3:
          LivePushMoreWidget.show();
          break;
      }
    }, wait: const Duration(seconds: 1));
  }
}
