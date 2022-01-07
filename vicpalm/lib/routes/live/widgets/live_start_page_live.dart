import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/start_widgets/live_start_head_widgest.dart';
import 'package:com_weclubbing_vicpalm/widgets/auto_hide_keyboard/auto_hide_keyboard.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 直播-主播端直播开始界面-开直播
class LiveStartPageLive extends StatefulWidget {
  ///
  const LiveStartPageLive({Key? key}) : super(key: key);

  @override
  _LiveStartPageLiveState createState() => _LiveStartPageLiveState();
}

class _LiveStartPageLiveState extends State<LiveStartPageLive>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final _controller = Get.find<LiveStartPushController>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final _cellThemeData = DSCellTheme.of(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xff252537),
      body: DSLoader(
        request: _controller.loadData,
        textStyle: context.t15.color_white(context),
        reloadTextStyle: context.t15.color_white(context),
        builder: (BuildContext context) {
          return SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: [
                  const SizedBox(height: 100),
                  const LiveStartHeadWidgets(),
                  const SizedBox(height: 11),
                  Container(
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(12)),
                    clipBehavior: Clip.hardEdge,
                    child: DSCellGroupTheme.merge(
                      data: DSCellGroupTheme.of(context).copyWith(
                        backgroundColor: Colors.white.withOpacity(0.16),
                        borderColor: Colors.white.withOpacity(0.04),
                      ),
                      child: DSCellTheme.merge(
                        data: DSCellTheme.of(context).copyWith(
                          highlightColor: Colors.white.withOpacity(0.1),
                          backgroundColor: Colors.transparent,
                          titleTextStyle: _cellThemeData.titleTextStyle!
                              .copyWith(color: Colors.white),
                          borderColor: Colors.white.withOpacity(0.04),
                          iconSize: 16,
                          rightIconColor: Colors.white,
                        ),
                        child: DSCellGroup(
                          border: false,
                          children: [
                            if (_controller.liveRemaiTimeStr.isNotEmpty)
                              DSCell(
                                title: '剩余时长',
                                rightIconWidget: Text(
                                  _controller.liveRemaiTimeStr,
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 14),
                                ),
                              ),
                            Obx(() {
                              final _isPrivate = _controller.openPrivate;
                              return DSCell(
                                title: '直播间私密房间',
                                rightIconWidget: DSSwitch(
                                  value: _isPrivate,
                                  onChange: ({required bool value}) {
                                    _controller.openPrivate = value;
                                  },
                                ),
                              );
                            }),
                            AutoHideKeyboard.single(
                              child: Obx(() {
                                final _isPrivate = _controller.openPrivate;
                                if (!_isPrivate) {
                                  return const SizedBox.shrink();
                                }
                                return TextField(
                                  controller: _controller.privatePasswordCtrl,
                                  inputFormatters: [
                                    _controller.privatePasswordFt
                                  ],
                                  autofocus: false,
                                  autocorrect: false,
                                  enableSuggestions: false,
                                  scrollPadding: EdgeInsets.zero,
                                  textInputAction: TextInputAction.done,
                                  style: CustomTheme.title3
                                      .copyWith(color: Colors.white),
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 0),
                                    hintText: '请输入直播间密码',
                                    hintStyle: CustomTheme.title3
                                        .copyWith(color: Colors.white),
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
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
                                    _controller.privatePassword = val;
                                  },
                                  onSubmitted: (_) {
                                    _controller.openPrivate =
                                        _controller.openPrivate;
                                  },
                                );
                              }),
                            ),
                            const Padding(
                              padding: EdgeInsets.only(left: 12),
                              child: DSDivider(),
                            ),
                            DSCell(
                              title: '编辑直播间分享海报',
                              rightIcon: Icons.edit,
                              border: false,
                              onPress: () {},
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 80),
                  DSButton(
                    text: '开始直播',
                    type: DSButtonType.primary,
                    size: DSButtonSize.large,
                    padding: const EdgeInsets.symmetric(
                        vertical: 13, horizontal: 64),
                    onPress: _gotoLivePush,
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    '—— 快邀请好友来看直播吧 ——',
                    style: TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      DSTouchable(
                        onPress: () {
                          print('朋友圈');
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              child: DSImage.asset(
                                'assets/images/live/share_pengyouquan_24.png',
                                width: 22,
                                height: 22,
                              ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      DSTouchable(
                        onPress: () {
                          print('微信');
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              child: DSImage.asset(
                                'assets/images/live/share_wechat_24.png',
                                width: 22,
                                height: 22,
                              ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      DSTouchable(
                        onPress: () {
                          print('链接');
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              child: DSImage.asset(
                                'assets/images/live/share_copy_24.png',
                                width: 22,
                                height: 22,
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _gotoLivePush() {
    if (_controller.textOrImgChange) {
      _controller.requestUpdateChatroomInfo();
    }
    Get.toNamed<void>(LivePageKeys.livePush);
  }
}
