import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/pages/live_push_child/live_push_products_page.dart';
import 'package:com_weclubbing_vicpalm/routes/live/pages/live_push_child/live_push_tabbar_products_class.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

import 'live_push_files_widget.dart';

final List<Map<String, String>> _controlsArr = [
  {'text': '预播管理', 'image': 'assets/images/live/live_icon_prebroadcast.png'},
  {'text': '商品', 'image': 'assets/images/live/live_icon_goods.png'},
  {'text': '开始直播', 'image': 'assets/images/live/live_buttom_player.png'},
  {'text': '聊天室', 'image': 'assets/images/live/live_buttom_chat.png'},
  {'text': '资料库', 'image': 'assets/images/live/live_buttom_portrait.png'}
];

///
class LivePushButtomWidgets extends StatefulWidget {
  ///
  const LivePushButtomWidgets({
    Key? key,
  }) : super(key: key);

  @override
  State<LivePushButtomWidgets> createState() => _LivePushButtomWidgetsState();
}

class _LivePushButtomWidgetsState extends State<LivePushButtomWidgets> {
  /// 开始控制器
  final _startController = Get.find<LiveStartController>();

  /// 推流控制器
  final _pushController = Get.find<LivePushController>();

  ///
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return _buildBottomBar();
    });
  }

  Widget _buildBottomBar() {
    /// live_buttom_pause

    final _slivers = <Widget>[];
    for (var i = 0; i < _controlsArr.length; i++) {
      if (i == 2) {
        _slivers.add(DSTouchable(
          onPress: () => _onPress(_controlsArr[i], i),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  border: const Border.fromBorderSide(
                    BorderSide(
                      width: 4,
                      color: Color(0x805E5E5E),
                    ),
                  ),
                ),
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: const Color(0xFF2F95FB),
                  ),
                  child: DSImage.asset(
                    _pushController.isPushValue == true
                        ? 'assets/images/live/live_buttom_pause.png'
                        : 'assets/images/live/live_buttom_player.png',
                    width: 36,
                    height: 36,
                  ),
                ),
              ),
            ],
          ),
        ));
      } else {
        _slivers.add(DSTouchable(
          onPress: () => _onPress(_controlsArr[i], i),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DSImage.asset(
                _controlsArr[i]['image'] ?? '',
                width: 24,
                height: 24,
              ),
              const SizedBox(height: 4),
              Text(
                _controlsArr[i]['text'] ?? '',
                style: CustomTheme.caption1.copyWith(color: Colors.white),
              ),
            ],
          ),
        ));
      }
    }
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        color: Colors.black.withOpacity(0.33),
        child: SafeArea(
          left: false,
          top: false,
          right: false,
          bottom: true,
          child: SizedBox(
            height: 72,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ..._slivers,
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onPress(Map<String, String> item, int index) {
    _controlsArr[index] = item;
    switch (index) {
      // 预播管理
      case 0:
        Get.toNamed<dynamic>(LivePageKeys.livePushPrepare);
        break;
      // 商品
      case 1:
        // showMaterialModalBottomSheet<dynamic>(
        //     context: context,
        //     enableDrag: false,
        //     backgroundColor: DSColors.black.withOpacity(0.3),
        //     builder: (BuildContext context) {
        //       return const LivePushTabBarProductsclass();
        //     });
        LivePushTabBarProductsclass.show();
        break;
      // 开直播
      case 2:
        // if (_startController.chatroomData.timePack == -1) {
        //   _startLive(item, index);
        // } else {
        //   DSDialog.show(
        //     titleText: '直播时长通知',
        //     messageText:
        //         "当前您的直播时长总计${_startController.liveTotaTimeStr}已使用时长${_startController.liveUseTimeStr},剩余时长${_startController.liveRemaiTimeStr}",
        //     confirmText: '继续开播',
        //     onConfirm: () {
        //       _startLive(item, index);
        //     },
        //   );
        // }
        DSDialog.show(
          titleText: '直播时长通知',
          messageText:
              "当前您的直播时长总计${_startController.liveTotaTimeStr}已使用时长${_startController.liveUseTimeStr},剩余时长${_startController.liveRemaiTimeStr}",
          confirmText: '继续开播',
          onConfirm: () {
            _startLive(item, index);
          },
        );
        break;
      // 聊天室
      case 3:
        break;
      // 资料库
      case 4:
        LivePushFilesWidget.show();
        break;
    }
  }

  void _startLive(Map<String, String> item, int index) {
    if (_startController.pushUrl != '') {
      /// 首先判断是否已经开始推流
      if (_pushController.isStartPushValue == true) {
        /// 判断当前是暂停还是直播中
        if (_pushController.isPushValue == true) {
          /// 暂停推流
          _pushController.pausePush();
          item['image'] = 'assets/images/live/live_buttom_player.png';
          _pushController.isPushValue = false;
        } else {
          /// 恢复推流
          _pushController.resumePush();
          item['image'] = 'assets/images/live/live_buttom_pause.png';
          _pushController.isPushValue = true;
        }
      } else {
        /// 开始直播
        _pushController.startPush(_startController.pushUrl);
        item['image'] = 'assets/images/live/live_buttom_pause.png';
        _pushController.isPushValue = true;
        _pushController.isStartPushValue = true;
      }
    }
  }
}
