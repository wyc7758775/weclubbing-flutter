import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/grid/grid.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/popup/popup.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'live_push_beauty_widget.dart';
import 'live_push_switch_quality_widget.dart';

final List<Map<String, dynamic>> _controlsArr = [
  <String, dynamic>{
    'index': 0,
    'text': '预播管理',
    'image': 'assets/images/live/live_more_audio.png',
    'enable': true,
  },
  <String, dynamic>{
    'index': 1,
    'text': '美颜',
    'image': 'assets/images/live/live_more_beauty.png',
    'enable': true,
  },
  <String, dynamic>{
    'index': 2,
    'text': '横竖屏',
    'image': 'assets/images/live/live_more_turn.png',
    'enable': true,
  },
  <String, dynamic>{
    'index': 3,
    'text': '权限管理',
    'image': 'assets/images/live/live_more_client.png',
    'enable': false,
  },
  <String, dynamic>{
    'index': 4,
    'text': '账户',
    'image': 'assets/images/live/live_more_wallet.png',
    'enable': true,
  },
  <String, dynamic>{
    'index': 5,
    'text': '清晰度',
    'image': 'assets/images/live/live_more_hd.png',
    'enable': true,
  },
  <String, dynamic>{
    'index': 6,
    'text': '推流链接',
    'image': 'assets/images/live/live_more_copy.png',
    'enable': true,
  },
  <String, dynamic>{
    'index': 7,
    'text': '设置',
    'image': 'assets/images/live/live_more_install.png',
    'enable': true,
  },
];

///
class LivePushMoreWidget extends GetView<LivePushController> {
  static DSOverlayFutureFunc? _cancel;

  /// 显示
  static Future<void> show() async {
    await hide();
    _cancel = DSPopup.show(
      child: const LivePushMoreWidget(),
      onCloseEnd: () async {
        _cancel = null;
      },
    );
  }

  /// 隐藏
  static Future<void> hide() async {
    if (_cancel != null) {
      try {
        await _cancel!();
      } catch (_) {}
      _cancel = null;
    }
  }

  ///
  const LivePushMoreWidget({Key? key}) : super(key: key);

  ///
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      color: context.color_white,
      child: DSGridTheme.merge(
        data: const DSGridThemeData(itemHeight: 80),
        child: _buildGrid(context),
      ),
    );
  }

  Widget _buildGrid(BuildContext context) {
    final _slivers = <Widget>[];
    for (var i = 0; i < _controlsArr.length; i++) {
      final _item = _controlsArr[i];
      final _enable = _item['enable'] as bool;
      if (_enable) {
        _slivers.add(
          DSGridItem(
            iconWidget: DSImage.asset(
              _item['image'] as String,
              width: 32,
              height: 32,
            ),
            text: _item['text'] as String,
            textStyle: context.t12,
            onPress: () => _onPress(context, _item['index'] as int),
          ),
        );
      }
    }
    return DSGrid(
      columnNum: 5,
      children: _slivers,
    );
  }

  void _onPress(BuildContext context, int index) {
    DebounceHelper.debounce('LivePushMore', () async {
      await hide();
      switch (index) {
        // 预播管理
        case 0:
          Get.toNamed<dynamic>(LivePageKeys.LiveVideoManagePage);
          break;
        // 美颜
        case 1:
          LivePushBeautyWidget.show();
          break;
        // 横竖屏
        case 2:
          controller.toggleFullScreen();
          break;
        // 权限管理
        case 3:
          break;
        // 账户
        case 4:
          Get.toNamed<dynamic>(LivePageKeys.LiveAccountManage);
          break;
        // 清晰度
        case 5:
          LivePushSwitchQualityWidget.show();
          break;
        // 推流链接
        case 6:
          final _url = Get.find<LiveStartPushController>().pushUrl;
          DSDialog.show(
            titleText: '推流链接',
            messageText: _url,
            confirmText: '复制',
            onConfirm: () {
              final _data = ClipboardData(text: _url);
              Clipboard.setData(_data);
              DSToast.show(text: "复制成功");
            },
          );
          break;
        // 设置
        case 7:
          Get.toNamed<dynamic>(LivePageKeys.LivePushSetting);
          break;
      }
    }, wait: const Duration(seconds: 1));
  }
}
