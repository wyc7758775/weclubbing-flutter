import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/start_widgets/live_start_head_widgest.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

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

  bool _isSecret = false;

  final _controller = Get.find<LiveStartPushController>();

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      body: DSLoader(
        request: () async {
          await _controller.loadData();
          if (_controller.pushUrl.isEmpty) {
            return const DSLoaderEvent.error(message: "直播间请求错误");
          }
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return Container(
            color: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(),
                const LiveStartHeadWidgets(),
                Container(
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(12)),
                  clipBehavior: Clip.hardEdge,
                  child: DSCellGroupTheme.merge(
                    data: DSCellGroupTheme.of(context).copyWith(
                      cellGroupBackgroundColor: Colors.white.withOpacity(0.16),
                      cellGroupBorderColor: Colors.white.withOpacity(0.04),
                    ),
                    child: DSCellTheme.merge(
                      data: DSCellTheme.of(context).copyWith(
                        cellHighlightColor: Colors.white.withOpacity(0.1),
                        cellBackgroundColor: Colors.transparent,
                        cellTextColor: Colors.white,
                        cellBorderColor: Colors.white.withOpacity(0.04),
                        cellIconSize: 16,
                        cellRightIconColor: Colors.white,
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
                          DSCell(
                            title: '直播间私密房间',
                            rightIconWidget: DSSwitch(
                              value: _isSecret,
                              onChange: ({required bool value}) {
                                setState(() {
                                  _isSecret = !_isSecret;
                                });
                              },
                            ),
                          ),
                          if (_isSecret)
                            TextField(
                              autofocus: true,
                              autocorrect: false,
                              enableSuggestions: false,
                              scrollPadding: EdgeInsets.zero,
                              keyboardType: TextInputType.number,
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
                              maxLength: 11,
                              // onChanged: _handlePhoneChange,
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
                DSButton(
                  text: '开始直播',
                  type: DSButtonType.primary,
                  size: DSButtonSize.large,
                  padding:
                      const EdgeInsets.symmetric(vertical: 13, horizontal: 64),
                  onPress: _gotoLivePush,
                ),
                const Text(
                  '—— 快邀请好友来看直播吧 ——',
                  style: TextStyle(color: Colors.white),
                ),
              ],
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
