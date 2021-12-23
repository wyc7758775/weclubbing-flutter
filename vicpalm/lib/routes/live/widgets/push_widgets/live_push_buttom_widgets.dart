import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/pages/live_push_child/live_push_products_page.dart';
import 'package:com_weclubbing_vicpalm/routes/live/pages/live_push_child/live_push_tabbar_products_class.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

import 'live_push_chat_widget.dart';
import 'live_push_files_widget.dart';
import 'live_push_more_widget.dart';

/// 竖屏底栏菜单
final List<Map<String, String>> _controlsArr = [
  {'text': '预播管理', 'image': 'assets/images/live/live_icon_prebroadcast.png'},
  {'text': '商品', 'image': 'assets/images/live/live_icon_goods.png'},
  {'text': '开始直播', 'image': 'assets/images/live/live_buttom_player.png'},
  {'text': '聊天室', 'image': 'assets/images/live/live_buttom_chat.png'},
  {'text': '资料库', 'image': 'assets/images/live/live_buttom_portrait.png'}
];

/// 横屏底栏菜单
final List<Map<String, String>> _LandscapeArr = [
  {'image': 'assets/images/live/live_lands_chat.png'},
  {'image': 'assets/images/live/live_lands_paper.png'},
  {'image': 'assets/images/live/live_lands_goods.png'},
  {'image': 'assets/images/live/live_lands_vmore.png'},
];

/// 直播底栏
class LivePushBottomWidgets extends GetView<LivePushController> {
  /// 构造
  const LivePushBottomWidgets({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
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
                      controller.isPushOrPauseValue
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
          color: Colors.black.withOpacity(controller.isPortrait ? 0.33 : 0),
          child: SafeArea(
            left: false,
            top: false,
            right: false,
            bottom: true,
            child: controller.isPortrait
                ? SizedBox(
                    height: 72,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: _slivers,
                    ),
                  )
                : _landscapeShow(),
          ),
        ),
      );
    });
  }

  Widget _landscapeShow() {
    return Expanded(
      child: Container(
        height: 72,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            DSTouchable(
              onPress: () {
                controller.togglePush();
              },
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
                        color: const Color(0xFF2057AD),
                      ),
                      child: DSImage.asset(
                        controller.isPushOrPauseValue
                            ? 'assets/images/live/live_buttom_pause.png'
                            : 'assets/images/live/live_buttom_player.png',
                        width: 36,
                        height: 36,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              child: SizedBox(
                height: 50,
                width: 150,
                child: TextField(
                  autofocus: false,
                  autocorrect: false,
                  enableSuggestions: false,
                  scrollPadding: EdgeInsets.zero,
                  style: CustomTheme.title3.copyWith(color: Colors.black),
                  controller: TextEditingController()
                    ..text = controller.liveMessageText,
                  decoration: InputDecoration(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                    hintText: '聊点啥吧...',
                    hintStyle: CustomTheme.title3.copyWith(color: Colors.grey),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(300.0),
                        borderSide: const BorderSide()),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  buildCounter: (
                    BuildContext context, {
                    required int currentLength,
                    required int? maxLength,
                    required bool isFocused,
                  }) =>
                      null,
                  maxLength: 60,
                  onChanged: (val) {
                    controller.liveMessageText = val;
                  },
                  // onChanged: _handlePhoneChange,
                ),
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            _landscapeMoreShow(),
          ],
        ),
      ),
    );
  }

  Widget _landscapeMoreShow() {
    final _sliversLandscape = <Widget>[];
    for (var i = 0; i < _LandscapeArr.length; i++) {
      _sliversLandscape.add(SizedBox(
        width: 50,
        height: 50,
        child: DSTouchable(
          onPress: () => _onPressLandscape(_LandscapeArr[i], i),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              DSImage.asset(
                _LandscapeArr[i]['image'] ?? '',
                width: 32,
                height: 32,
              ),
            ],
          ),
        ),
      ));
    }
    return SizedBox(
      height: 72,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: _sliversLandscape,
      ),
    );
  }

  /// 竖屏点击事件
  void _onPress(Map<String, String> item, int index) {
    _controlsArr[index] = item;
    switch (index) {
      // 预播管理
      case 0:
        Get.toNamed<dynamic>(LivePageKeys.livePushPrepare);
        break;
      // 商品
      case 1:
        LivePushTabBarProductsclass.show();
        break;
      // 开直播
      case 2:
        controller.togglePush();
        break;
      // 聊天室
      case 3:
        LivePushChatWidget.show();
        break;
      // 资料库
      case 4:
        LivePushFilesWidget.show();
        break;
    }
  }

  ///  横屏点击事件
  void _onPressLandscape(Map<String, String> item, int index) {
    switch (index) {
      // 聊天室
      case 0:
        LivePushChatWidget.show();
        break;
      //  资料库
      case 1:
        LivePushFilesWidget.show();
        break;
      // 商品
      case 2:
        LivePushTabBarProductsclass.show();
        break;
      // 更多
      case 3:
        LivePushMoreWidget.show();
        break;
    }
  }
}
