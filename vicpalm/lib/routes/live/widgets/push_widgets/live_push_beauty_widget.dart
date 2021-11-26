import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:flutter/material.dart';
import 'package:tx_lite_av_sdk/tx_lite_av_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 美颜组件
class LivePushBeautyWidget extends GetView<LivePushController> {
  static DSOverlayFutureFunc? _cancel;

  /// 显示
  static Future<void> show() async {
    await hide();
    _cancel = DSPopup.show(
      child: const LivePushBeautyWidget(),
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
  const LivePushBeautyWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.color_black_80,
      child: SafeArea(
        left: false,
        top: false,
        right: false,
        bottom: true,
        child: Container(
          padding: const EdgeInsets.all(10),
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              renderBeautySliderByType(
                  context, LivePushBeautyLevelType.beautyLevel),
              const SizedBox(height: 12),
              renderBeautySliderByType(
                  context, LivePushBeautyLevelType.whiteningLevel),
              const SizedBox(height: 12),
              renderBeautySliderByType(
                  context, LivePushBeautyLevelType.ruddyLevel),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Obx(
                      () => renderButtonByType(
                        context,
                        type: TxLiteAvSdkDEFBeautyStyle.BEAUTY_STYLE_SMOOTH,
                        text: '光滑',
                        isActive: controller.beautyStyle.value ==
                            TxLiteAvSdkDEFBeautyStyle.BEAUTY_STYLE_SMOOTH,
                      ),
                    ),
                    Obx(
                      () => renderButtonByType(
                        context,
                        type: TxLiteAvSdkDEFBeautyStyle.BEAUTY_STYLE_NATURE,
                        text: '自然',
                        isActive: controller.beautyStyle.value ==
                            TxLiteAvSdkDEFBeautyStyle.BEAUTY_STYLE_NATURE,
                      ),
                    ),
                    Obx(
                      () => renderButtonByType(
                        context,
                        type: TxLiteAvSdkDEFBeautyStyle.BEAUTY_STYLE_HAZY,
                        text: '朦胧',
                        isActive: controller.beautyStyle.value ==
                            TxLiteAvSdkDEFBeautyStyle.BEAUTY_STYLE_HAZY,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 渲染美颜滑条
  Widget renderBeautySliderByType(
      BuildContext context, LivePushBeautyLevelType type) {
    return Obx(() {
      late int _value;
      switch (type) {
        case LivePushBeautyLevelType.beautyLevel:
          _value = controller.beautyLevel.value;
          break;
        case LivePushBeautyLevelType.whiteningLevel:
          _value = controller.whiteningLevel.value;
          break;
        case LivePushBeautyLevelType.ruddyLevel:
          _value = controller.ruddyLevel.value;
          break;
      }
      return Row(
        children: [
          Expanded(
            flex: 2,
            child: DSSlider(
              value: _value.toDouble(),
              min: 0,
              max: 9,
              divisions: 9,
              onChanged: (v) => _changeBeauty(v, type),
            ),
          ),
          SizedBox(width: context.wbSize.s10),
          Text(
            _value.toString(),
            style: context.t14.color_white(context),
          ),
        ],
      );
    });
  }

  /// 渲染美颜按钮
  Widget renderButtonByType(
    BuildContext context, {
    required int type,
    required String text,
    bool isActive = false,
  }) {
    return GestureDetector(
      onTap: () {
        controller.changeBeauty(style: type);
      },
      child: Container(
        width: 48,
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: isActive ? context.color_primary : context.color_white,
        ),
        child: Text(
          text,
          style: context.t14.copyWith(
              color: isActive ? context.color_white : context.color_black),
        ),
      ),
    );
  }

  void _changeBeauty(double value, LivePushBeautyLevelType type) {
    int _beautyLevel = controller.beautyLevel.value;
    int _whiteningLevel = controller.whiteningLevel.value;
    int _ruddyLevel = controller.ruddyLevel.value;
    switch (type) {
      case LivePushBeautyLevelType.beautyLevel:
        _beautyLevel = value.toInt();
        break;
      case LivePushBeautyLevelType.whiteningLevel:
        _whiteningLevel = value.toInt();
        break;
      case LivePushBeautyLevelType.ruddyLevel:
        _ruddyLevel = value.toInt();
        break;
    }
    controller.changeBeauty(
      beautyLV: _beautyLevel,
      whiteningLV: _whiteningLevel,
      ruddyLV: _ruddyLevel,
    );
  }
}
