import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_video.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepares_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_video_manage_entity.dart';

import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

import 'live_push_editor_video.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端-录制管理
@GetXRouteGetPage(
    name: LivePageKeys.LivePushVideoManagePage, binding: LivePushBinding)
class LivePushVideoManagePage extends StatefulWidget {
  ///
  const LivePushVideoManagePage({Key? key}) : super(key: key);

  @override
  _LivePushVideoManagePageState createState() =>
      _LivePushVideoManagePageState();
}

class _LivePushVideoManagePageState extends State<LivePushVideoManagePage>
    with WidgetsBindingObserver {
  /// 控制器
  final _livePushController = Get.find<LivePushController>();

  final _LiveStartController = Get.find<LiveStartPushController>();

  int selectIndex = -1;

  /// 编辑/删除
  final editOrDeleteList = <DSActionSheetItem>[
    DSActionSheetItem(name: '查看', color: DSColors.black),
    DSActionSheetItem(name: '编辑', color: DSColors.black),
    DSActionSheetItem(name: '删除', color: DSColors.black),
  ];

  final editOrDeleteStopList = <DSActionSheetItem>[
    DSActionSheetItem(name: '停止播放源', color: DSColors.black),
    DSActionSheetItem(name: '查看', color: DSColors.black),
    DSActionSheetItem(name: '编辑', color: DSColors.black),
    DSActionSheetItem(name: '删除', color: DSColors.black),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '录制播管理',
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: DSList<LivePushVideoManageList>.list(
            listController: _livePushController.livePushVideoListCtr,
            refreshable: true,
            itemBuilder: _itemBuilder,
            requestNetworkData: _livePushController.getRequestVideoManage,
          ),
        ),
        // const IMChatSendWidget(),
      ],
    );
  }

  Widget _itemBuilder(LivePushVideoManageList item, int index) {
    final _cellThemeData = DSCellTheme.of(context);
    if (item.isPlay == 1 && selectIndex == -1) {
      selectIndex = index;
      if (selectIndex == -2) {
        selectIndex = -1;
      }
    }
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 5,
        horizontal: 12,
      ),
      child: Column(
        children: <Widget>[
          Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            clipBehavior: Clip.hardEdge,
            child: DSCellGroupTheme.merge(
              data: DSCellGroupTheme.of(context).copyWith(
                backgroundColor: Colors.white.withOpacity(0.16),
                borderColor: Colors.white.withOpacity(0.04),
              ),
              child: DSCellTheme.merge(
                data: DSCellTheme.of(context).copyWith(
                  highlightColor: Colors.white.withOpacity(0.1),
                  backgroundColor: Colors.white,
                  titleTextStyle: _cellThemeData.titleTextStyle!
                      .copyWith(color: Colors.white),
                  borderColor: Colors.white.withOpacity(0.04),
                  iconSize: 16,
                  rightIconColor: Colors.white,
                ),
                child: DSCellGroup(
                  border: false,
                  children: [
                    DSCell(
                      titleWidget: _titleContent(item, index),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _imageLeft(LivePushVideoManageList item) {
    return Container(
      decoration: BoxDecoration(
        color: CustomTheme.gray_3,
        borderRadius: BorderRadius.circular(
          CustomTheme.borderWidthBase * 4,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: item.fileBg != null
          ? DSImage.network(
              item.fileBg ?? '',
              width: 60,
              height: 60,
            )
          : null,
    );
  }

  Widget _titleContent(LivePushVideoManageList item, int index) {
    /// 视频创建时间
    late Duration livePushVideoEndTime =
        DateTime.now().millisecondsSinceEpoch.milliseconds;
    if (item.endTime != null) {
      livePushVideoEndTime = Duration(seconds: item.endTime!);
    }
    return Obx(() {
      final aa = _livePushController.isOpenRecordedPlayValue;
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _imageLeft(item),
              const SizedBox(
                width: 12,
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            item.fileName ?? '',
                            style: TextStyle(
                              fontSize: 16,
                              color: DSColors.black,
                            ),
                          ),
                        ),
                        if (selectIndex == index && aa)
                          Image.asset(
                              "assets/images/live/live_playback_gif.gif",
                              width: 52,
                              height: 16),
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Text(
                      '时长：${liveDuration(item.duration as int)}',
                      style: TextStyle(
                        fontSize: 10,
                        color: DSColors.black6,
                      ),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      livePushVideoEndTime.dateTime
                          .format(format: 'yyyy-MM-dd HH:mm'),
                      style: TextStyle(
                        fontSize: 10,
                        color: DSColors.black6,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              DSTouchable(
                onPress: () => handlePlayRecording(item, index),
                child: Container(
                  width: 60,
                  height: 20,
                  decoration: BoxDecoration(
                    // color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.blue,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        '确定播放',
                        textAlign: TextAlign.center,
                        style:
                            CustomTheme.caption1.copyWith(color: Colors.blue),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(
                width: 16,
              ),
              DSTouchable(
                onPress: () => handleEditOrDelete(item, index),
                child: SizedBox(
                  width: 36,
                  height: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset("assets/images/live/live_record_point.png",
                          width: 12, height: 12),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

  /// 确定播放
  void handlePlayRecording(LivePushVideoManageList videoItem, int index) {
    if (selectIndex == index) {
      DSToast.show(text: "当前已是开启状态");
      return;
    }
    if (videoItem.fileId != null && videoItem.videoUrl != null) {
      _livePushController.setPlayRecording(
          _LiveStartController.chatroomId,
          videoItem.fileId.toString(),
          videoItem.videoUrl.toString(),
          videoItem);
      selectIndex = index;
    }
  }

  /// 编辑/删除面板
  void handleEditOrDelete(LivePushVideoManageList videoItem, int index) {
    DSActionSheet.show(
      actions: selectIndex == index ? editOrDeleteStopList : editOrDeleteList,
      cancelText: '取消',
      fullWidth: true,
      onSelect: (item, index) {
        if (item.name == '查看') {
          Get.toNamed<void>(
            BasePageKeys.simpleVideo,
            arguments: SimpleVideoProps(
              url: videoItem.videoUrl,
              splashUrl: videoItem.fileBg,
            ),
          );
        } else if (item.name == '编辑') {
          Get.toNamed<void>(
            LivePageKeys.livePushEditorVideo,
            arguments: LivePushVideoDetailsProps(
              videoItem: videoItem,
            ),
          );
        } else if (item.name == '删除') {
          DSDialog.show(
            titleText: '提示',
            messageText: '是否删除该视频?',
            confirmText: '删除',
            onConfirm: () {
              if (videoItem.fileId != null) {
                _livePushController.deleteRecordingFile(videoItem.fileId!);
              }
            },
          );
        } else if (item.name == '停止播放源') {
          final stopPlay = _livePushController
              .stopPlayRecording(_LiveStartController.chatroomId);
          if (stopPlay != null) {
            setState(() {
              selectIndex = -2;
            });
            DSToast.show(text: "已停止播放");
          }
        }
      },
    );
  }

  String liveDuration(int duration) {
    String h =
        duration ~/ 3600 < 10 ? '0${duration ~/ 3600}' : '${duration ~/ 3600}';
    String m = (duration ~/ 60 % 60) < 10
        ? '0${duration ~/ 60 % 60}'
        : '${duration ~/ 60 % 60}';
    String s = (duration % 60) < 10 ? '0${duration % 60}' : '${duration % 60}';

    return '$h:$m:$s';
  }
}
