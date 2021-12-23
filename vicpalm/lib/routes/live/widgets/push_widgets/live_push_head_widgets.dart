import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/pages/live_detail_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///
class LivePushHeadWidgets extends StatefulWidget {
  ///
  const LivePushHeadWidgets({
    Key? key,
  }) : super(key: key);

  @override
  State<LivePushHeadWidgets> createState() => _LivePushHeadWidgetsState();
}

class _LivePushHeadWidgetsState extends State<LivePushHeadWidgets> {
  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 开始控制器
  final _startController = Get.find<LiveStartPushController>();

  /// 推流控制器
  final _pushController = Get.find<LivePushController>();

  ///
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return _buildCompanyBar();
    });
  }

  Widget _buildCompanyBar() {
    final liveText = _startController.liveText;
    final liveImage = _startController.liveImage;
    final livePeopleCount = _pushController.livePeopleCountValue;
    return Positioned(
      top: 0,
      left: 0,
      child: SafeArea(
        left: false,
        top: true,
        right: false,
        bottom: false,
        child: Container(
          margin: const EdgeInsets.only(top: 15, left: 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!_pushController.isPortrait)
                DSTouchable(
                  onPress: () {
                    _pushController.toggleFullScreen();
                  },
                  child: const SizedBox(
                    width: 50,
                    height: 50,
                    child: Icon(
                      Icons.arrow_back_ios,
                      size: 24,
                      color: Colors.white,
                    ),
                  ),
                ),
              GestureDetector(
                onTap: () {
                  Get.toNamed<void>(
                    LivePageKeys.LiveDetailPage,
                    arguments: LiveDetailPageProps(
                      roomId: _startController.chatroomData.id!,
                      merchantCode: _userController.merchantInfo.code!,
                    ),
                  );
                },
                child: Container(
                  width: 208,
                  height: 40,
                  padding: const EdgeInsets.only(
                      left: 4, right: 8, top: 2, bottom: 2),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: DSImage.network(
                          OssHelper.resizeImage(liveImage),
                          width: 32,
                          height: 32,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              liveText,
                              maxLines: 1,
                              style: CustomTheme.title4
                                  .copyWith(color: Colors.white),
                            ),
                            Text(
                              '$livePeopleCount人观看',
                              maxLines: 1,
                              style: CustomTheme.caption1
                                  .copyWith(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                      DSButton(
                        type: DSButtonType.primary,
                        size: DSButtonSize.small,
                        text: '编辑',
                        onPress: () {
                          Get.toNamed<void>(
                              LivePageKeys.livePushEditorInfoPage);
                        },
                      )
                    ],
                  ),
                ),
              ),
              // const SizedBox(height: 10),
              // Row(
              //   children: [
              //     Stack(
              //       children: [
              //         ...List<int>.generate(6, (int index) => index)
              //             .map<Widget>(
              //               (e) => Container(
              //                 margin: EdgeInsets.only(left: e * 18),
              //                 child: Container(
              //                   width: 26,
              //                   height: 26,
              //                   // margin: const EdgeInsets.only(left: -7),
              //                   decoration: BoxDecoration(
              //                     color: Colors.green,
              //                     borderRadius: BorderRadius.circular(13),
              //                   ),
              //                   clipBehavior: Clip.hardEdge,
              //                 ),
              //               ),
              //             )
              //             .toList(),
              //         Container(
              //           margin: const EdgeInsets.only(left: 6 * 18),
              //           child: Container(
              //             width: 26,
              //             height: 26,
              //             decoration: BoxDecoration(
              //               color: Colors.green,
              //               borderRadius: BorderRadius.circular(13),
              //             ),
              //             clipBehavior: Clip.hardEdge,
              //             child: const Icon(
              //               Icons.close,
              //               size: 24,
              //               color: Colors.white,
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //     Container(
              //       height: 26,
              //       padding: const EdgeInsets.symmetric(horizontal: 8),
              //       margin: const EdgeInsets.only(left: 2),
              //       decoration: BoxDecoration(
              //         color: Colors.black.withOpacity(0.6),
              //         borderRadius: BorderRadius.circular(13),
              //       ),
              //       clipBehavior: Clip.hardEdge,
              //       alignment: Alignment.center,
              //       child: Text(
              //         '已有5040人浏览',
              //         maxLines: 1,
              //         style: CustomTheme.caption1.copyWith(color: Colors.white),
              //       ),
              //     ),
              //   ],
              // ),
              Obx(() {
                final _isStartPush = _pushController.isStartPushValue;
                final _isRecording = _pushController.isRecording;
                if (!_isStartPush) {
                  return const SizedBox.shrink();
                }
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: _pushController.toggleRecording,
                      child: Container(
                        height: 26,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        clipBehavior: Clip.hardEdge,
                        alignment: Alignment.center,
                        child: !_isRecording
                            ? Text(
                                '开启录制',
                                maxLines: 1,
                                style: context.t13.color_white(context),
                              )
                            : DSCountdown(
                                duration: Duration(
                                  seconds: _startController
                                      .getRecordingMP4Template()!
                                      .duration!,
                                ),
                                builder: (d) {
                                  return Text(
                                    '${d.inHours}${d.inMinutes}:${d.inSeconds}${d.inMilliseconds}',
                                    maxLines: 1,
                                    style: context.t13.color_white(context),
                                  );
                                },
                                onFinished: () {
                                  _pushController.toggleRecording(
                                    countdownFinished: true,
                                  );
                                },
                              ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
