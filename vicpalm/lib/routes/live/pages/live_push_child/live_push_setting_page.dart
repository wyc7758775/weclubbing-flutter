import 'dart:convert';

import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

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
  final _livePushController = Get.find<LivePushController>();

  late TextEditingController _textCtrl;

  @override
  void initState() {
    _textCtrl =
        TextEditingController(text: _livePushController.privatePassword);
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
            final _isOpenSound = _livePushController.isOpenSound;
            final _selectedOrderSound = _livePushController.selectedOrderSound;
            final _selectedRedSound = _livePushController.selectedRedSound;
            final _openPrivate = _livePushController.openPrivate;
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
                              _livePushController.isOpenSound =
                                  !_livePushController.isOpenSound;

                              /// 音效打开，两个自动选中，反之关闭都不选中
                              if (_livePushController.isOpenSound) {
                                _livePushController.selectedOrderSound = true;
                                _livePushController.selectedRedSound = true;
                              } else {
                                _livePushController.selectedOrderSound = false;
                                _livePushController.selectedRedSound = false;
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
                                      _livePushController.selectedOrderSound =
                                          !_livePushController
                                              .selectedOrderSound;

                                      /// 两个都不选中，音效自动关闭
                                      if (!_livePushController
                                              .selectedRedSound &&
                                          !_livePushController
                                              .selectedOrderSound) {
                                        _livePushController.isOpenSound = false;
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
                                      _livePushController.selectedRedSound =
                                          !_livePushController.selectedRedSound;

                                      /// 两个都不选中，音效自动关闭
                                      if (!_livePushController
                                              .selectedRedSound &&
                                          !_livePushController
                                              .selectedOrderSound) {
                                        _livePushController.isOpenSound = false;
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
                              _livePushController.openPrivate =
                                  !_livePushController.openPrivate;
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
                                  controller: _textCtrl,
                                  autofocus: false,
                                  autocorrect: false,
                                  enableSuggestions: false,
                                  scrollPadding: EdgeInsets.zero,
                                  keyboardType: TextInputType.number,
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
                                    fillColor: Colors
                                        .white, //背景颜色，必须结合filled: true,才有效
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
                                    _livePushController.privatePassword = val;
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
                                  onPress: () {},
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
                                    _livePushController.openPrivate = true;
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

  void _handlePress() {
    // Get.toNamed<void>(
    //   IMPageKeys.imChatDetail,
    //   arguments: IMChatDetailPageProps(
    //     id: item.groupId!,
    //     type: EMConversationType.GroupChat,
    //   ),
    // );
  }
}
