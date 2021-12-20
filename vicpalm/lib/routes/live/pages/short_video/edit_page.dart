import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';

/// 直播-短视频编辑
@GetXRouteGetPage(name: LiveShortVideoPageKeys.liveShortVideoEditPage)
class LiveShortVideoEditPage extends StatefulWidget {
  ///
  const LiveShortVideoEditPage({Key? key}) : super(key: key);

  @override
  _LiveShortVideoEditPageState createState() => _LiveShortVideoEditPageState();
}

class _LiveShortVideoEditPageState extends State<LiveShortVideoEditPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  /// 短视频列表控制器
  final _shortVideoListController =
      Get.find<LiveStartShortVideoListController>();

  @override
  void dispose() {
    super.dispose();
    _shortVideoListController.clearShortVideoDraftPage();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: context.color_white,
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          const Spacer(),
          Container(
            color: const Color(0xff252537),
            padding: const EdgeInsets.all(12),
            child: SafeArea(
              left: false,
              top: false,
              right: false,
              bottom: true,
              child: DSButton(
                size: DSButtonSize.large,
                type: DSButtonType.primary,
                text: '确定',
                onPress: _confirm,
                mainAxisSize: MainAxisSize.max,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _confirm() {}
}
