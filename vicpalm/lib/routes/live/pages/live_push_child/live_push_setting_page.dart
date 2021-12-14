import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端-预播管理
@GetXRouteGetPage(
    name: LivePageKeys.LivePushSetting,
    binding: LivePushBinding,
    popGesture: false)
class LivePushSettingManagePage extends StatefulWidget {
  ///
  const LivePushSettingManagePage({Key? key}) : super(key: key);

  @override
  _LivePushSettingManagePageState createState() =>
      _LivePushSettingManagePageState();
}

class _LivePushSettingManagePageState extends State<LivePushSettingManagePage> {
  /// 控制器
  final _liveStartPushController = Get.find<LiveStartPushController>();

  @override
  void initState() {
    super.initState();
    _liveStartPushController.privatePasswordCtrl.text =
        _liveStartPushController.privatePassword;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '设置',
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Obx(() {
            final _isOpenSound = _liveStartPushController.isOpenSound;
            final _selectedOrderSound =
                _liveStartPushController.selectedOrderSound;
            final _selectedRedSound = _liveStartPushController.selectedRedSound;
            final _openPrivate = _liveStartPushController.openPrivate;
            return Container(
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DSCellGroup(
                    border: false,
                    children: [
                      DSCell(
                        title: '音效设置',
                        rightIconWidget: DSSwitch(
                          value: _isOpenSound,
                          onChange: ({required bool value}) {
                            setState(() {
                              _liveStartPushController.isOpenSound =
                                  !_liveStartPushController.isOpenSound;

                              /// 音效打开，两个自动选中，反之关闭都不选中
                              if (_liveStartPushController.isOpenSound) {
                                _liveStartPushController.selectedOrderSound =
                                    true;
                                _liveStartPushController.selectedRedSound =
                                    true;
                              } else {
                                _liveStartPushController.selectedOrderSound =
                                    false;
                                _liveStartPushController.selectedRedSound =
                                    false;
                              }
                            });
                          },
                        ),
                      ),
                      if (_isOpenSound)
                        Container(
                          child: DSCellGroupTheme.merge(
                            data: DSCellGroupTheme.of(context).copyWith(
                              cellGroupBackgroundColor:
                                  Colors.white.withOpacity(0.16),
                              cellGroupBorderColor:
                                  Colors.white.withOpacity(0.04),
                            ),
                            child: DSCellTheme.merge(
                              data: DSCellTheme.of(context).copyWith(
                                cellHighlightColor:
                                    Colors.white.withOpacity(0.1),
                                cellBackgroundColor: const Color(0xFFF1F2F5),
                                cellTextColor: Colors.black,
                                cellBorderColor: Colors.white.withOpacity(0.04),
                                cellIconSize: 16,
                                cellRightIconColor: Colors.white,
                              ),
                              child: DSCellGroup(
                                border: false,
                                children: [
                                  DSCell(
                                    leftIconWidget: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        // color: CustomTheme.gray_3,
                                        borderRadius: BorderRadius.circular(
                                          CustomTheme.borderWidthBase * 10,
                                        ),
                                      ),
                                      clipBehavior: Clip.hardEdge,
                                      child: DSImage.asset(
                                        _selectedOrderSound
                                            ? 'assets/images/im/im_selector.png'
                                            : 'assets/images/im/im_selector_default.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                    ),
                                    title: '订单音效',
                                    onPress: () {
                                      _liveStartPushController
                                              .selectedOrderSound =
                                          !_liveStartPushController
                                              .selectedOrderSound;

                                      /// 两个都不选中，音效自动关闭
                                      if (!_liveStartPushController
                                              .selectedRedSound &&
                                          !_liveStartPushController
                                              .selectedOrderSound) {
                                        _liveStartPushController.isOpenSound =
                                            false;
                                      }
                                    },
                                  ),
                                  DSCell(
                                    leftIconWidget: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        // color: CustomTheme.gray_3,
                                        borderRadius: BorderRadius.circular(
                                          CustomTheme.borderWidthBase * 10,
                                        ),
                                      ),
                                      clipBehavior: Clip.hardEdge,
                                      child: DSImage.asset(
                                        _selectedRedSound
                                            ? 'assets/images/im/im_selector.png'
                                            : 'assets/images/im/im_selector_default.png',
                                        width: 20,
                                        height: 20,
                                      ),
                                    ),
                                    title: '红包音效',
                                    onPress: () {
                                      _liveStartPushController
                                              .selectedRedSound =
                                          !_liveStartPushController
                                              .selectedRedSound;

                                      /// 两个都不选中，音效自动关闭
                                      if (!_liveStartPushController
                                              .selectedRedSound &&
                                          !_liveStartPushController
                                              .selectedOrderSound) {
                                        _liveStartPushController.isOpenSound =
                                            false;
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      DSCell(
                        title: '私密房间',
                        rightIconWidget: DSSwitch(
                          value: _openPrivate,
                          onChange: ({required bool value}) {
                            setState(() {
                              _liveStartPushController.openPrivate =
                                  !_liveStartPushController.openPrivate;
                            });
                          },
                        ),
                      ),
                      if (_openPrivate)
                        Container(
                          height: 80,
                          color: const Color(0xFFF1F2F5),
                          child: Row(
                            children: [
                              const SizedBox(width: 16),
                              Expanded(
                                child: TextField(
                                  controller: _liveStartPushController
                                      .privatePasswordCtrl,
                                  inputFormatters: [
                                    _liveStartPushController.privatePasswordFt
                                  ],
                                  autofocus: false,
                                  autocorrect: false,
                                  enableSuggestions: false,
                                  scrollPadding: EdgeInsets.zero,
                                  textInputAction: TextInputAction.done,
                                  style: CustomTheme.title3
                                      .copyWith(color: Colors.black),
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 0),
                                    hintText: '请输入直播间密码',
                                    hintStyle: CustomTheme.title3
                                        .copyWith(color: Colors.grey),
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    fillColor: Colors.white,
                                    //背景颜色，必须结合filled: true,才有效
                                    filled: true, //重点，必须设置为true，fillColor才有效
                                  ),
                                  buildCounter: (
                                    BuildContext context, {
                                    required int currentLength,
                                    required int? maxLength,
                                    required bool isFocused,
                                  }) =>
                                      null,
                                  maxLength: 6,
                                  onChanged: (val) {
                                    _liveStartPushController.privatePassword =
                                        val;
                                  },
                                  onSubmitted: (_) {
                                    _liveStartPushController.openPrivate =
                                        _liveStartPushController.openPrivate;
                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                width: 36,
                                height: 20,
                                decoration: BoxDecoration(
                                  // color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: Colors.blue,
                                  ),
                                ),
                                child: DSTouchable(
                                  onPress: () {
                                    final _data = ClipboardData(
                                        text: _liveStartPushController
                                            .privatePassword);
                                    Clipboard.setData(_data);
                                    DSToast.show(text: "复制成功");
                                  },
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '复制',
                                        style: CustomTheme.caption1
                                            .copyWith(color: Colors.blue),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                width: 36,
                                height: 20,
                                decoration: BoxDecoration(
                                  // color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: Colors.blue,
                                  ),
                                ),
                                child: DSTouchable(
                                  onPress: () {
                                    if (_liveStartPushController
                                            .privatePassword ==
                                        '') {
                                      DSToast.show(text: '请输入六位数字密码');
                                      return;
                                    }
                                    _liveStartPushController.openPrivate = true;
                                    FocusScope.of(context).unfocus();
                                  },
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '保存',
                                        style: CustomTheme.caption1
                                            .copyWith(color: Colors.blue),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ),
        // const IMChatSendWidget(),
      ],
    );
  }
}
