import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:flutter/material.dart';
import 'package:tx_lite_av_sdk/tx_lite_av_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

final _qualities = <Map<String, dynamic>>[
  <String, dynamic>{
    'text': '标清360P',
    'quality': TxLiteAvSdkDEFVideoQuality.VIDEO_QUALITY_STANDARD_DEFINITION,
  },
  <String, dynamic>{
    'text': '高清540P',
    'quality': TxLiteAvSdkDEFVideoQuality.VIDEO_QUALITY_HIGH_DEFINITION,
  },
  <String, dynamic>{
    'text': '超清720P',
    'quality': TxLiteAvSdkDEFVideoQuality.VIDEO_QUALITY_SUPER_DEFINITION,
  },
  <String, dynamic>{
    'text': '蓝光1080P',
    'quality': TxLiteAvSdkDEFVideoQuality.VIDEO_QUALITY_ULTRA_DEFINITION,
  }
];

/// 美颜组件
class LivePushSwitchQualityWidget extends GetView<LivePushController> {
  static DSOverlayFutureFunc? _cancel;

  /// 显示
  static Future<void> show() async {
    await hide();
    _cancel = DSPopup.show(
      child: const LivePushSwitchQualityWidget(),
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
  const LivePushSwitchQualityWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _cellThemeData = DSCellTheme.of(context);
    return DSCellGroupTheme.merge(
      data: DSCellGroupTheme.of(context).copyWith(
        backgroundColor: context.color_black_80,
        borderColor: context.color_grey1,
      ),
      child: DSCellTheme.merge(
        data: DSCellTheme.of(context).copyWith(
          backgroundColor: Colors.transparent,
          highlightColor: context.color_grey1,
          borderColor: context.color_grey1,
          titleTextStyle: _cellThemeData.titleTextStyle!
              .copyWith(color: context.color_white),
        ),
        child: Container(
          color: const Color.fromRGBO(0, 0, 0, 0.8),
          child: SafeArea(
            left: false,
            top: false,
            right: false,
            bottom: true,
            child: DSCellGroup(
              children: _qualities.map((e) => renderItem(context, e)).toList(),
            ),
          ),
        ),
      ),
    );
  }

  /// 渲染美颜滑条
  Widget renderItem(BuildContext context, Map<String, dynamic> item) {
    return Obx(() {
      final _quality = item['quality'] as int;
      final _active = controller.quality == _quality;
      return DSCell(
        leftIconWidget: DSImage.asset(
          'assets/images/live/live_buttom_player.png',
          width: 20,
          height: 20,
        ),
        title: item['text'] as String,
        rightIconWidget: Icon(
          _active ? Icons.circle : Icons.circle_outlined,
          color: _active ? context.color_primary : context.color_white,
          size: context.wbSize.iconSize16,
        ),
        onPress: () async {
          final _success = await controller.changeQuality(_quality);
          await hide();
          DSToast.show(text: '设置${_success ? '成功' : '失败'}');
        },
      );
    });
  }
}
