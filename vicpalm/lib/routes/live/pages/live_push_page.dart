import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_buttom_widgets.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_head_widgets.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_right_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:tx_lite_av_sdk/tx_lite_av_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端直播界面
@GetXRouteGetPage(name: LivePageKeys.livePush, binding: LivePushBinding)
class LivePushPage extends StatefulWidget {
  ///
  const LivePushPage({Key? key}) : super(key: key);

  @override
  _LivePushPageState createState() => _LivePushPageState();
}

class _LivePushPageState extends State<LivePushPage>
    with WidgetsBindingObserver {
  /// 控制器
  final _controller = Get.find<LivePushController>();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _controller.stopPreview();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.inactive: // 处于这种状态的应用程序应该假设它们可能在任何时候暂停。
      case AppLifecycleState.paused: // 界面不可见，后台
      case AppLifecycleState.detached: // APP结束时调用
        _controller.stopPreview();
        break;
      case AppLifecycleState.resumed: //从后台切换前台，界面可见
        _controller.startPreview();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          _buildPusher(),
          _buildPushMask(),
          const LivePushHeadWidgets(),
          _buildClose(),
          const LivePushButtomWidgets(),
          const LivePushRightWidgets(),
        ],
      ),
    );
  }

  /// 画面
  Widget _buildPusher() {
    return TxLiteAvSdkLivePusher(
      controller: _controller.pushController,
      listener: _controller.pushListener,
      onViewCreated: _controller.handleViewCreated,
    );
  }

  /// 开始直播遮罩
  Widget _buildPushMask() {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 13.0, sigmaY: -29.0),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          alignment: Alignment.center,
          // decoration: BoxDecoration(
          // boxShadow: [BoxShadow(color: Colors.white.withOpacity(0.4))],
          // gradient: LinearGradient(
          //   begin: Alignment.topLeft,
          //   end: Alignment.bottomRight,
          //   colors: [
          //     Colors.white.withOpacity(0.1),
          //     Colors.white.withOpacity(0.2),
          //     Colors.white.withOpacity(0.3),
          //     Colors.white.withOpacity(0.4),
          //     Colors.white.withOpacity(0.5),
          //     Colors.white.withOpacity(0.4),
          //     Colors.white.withOpacity(0.3),
          //     Colors.white.withOpacity(0.2),
          //     Colors.white.withOpacity(0.1),
          //   ],
          // ),
          // ),
          child: const Icon(
            Icons.play_arrow_rounded,
            size: 100,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildClose() {
    return Positioned(
      top: 0,
      right: 0,
      child: SafeArea(
        left: false,
        top: true,
        right: false,
        bottom: false,
        child: Container(
          margin: const EdgeInsets.only(top: 15, right: 20),
          child: DSTouchable(
            onPress: () {
              Get.back<dynamic>();
            },
            child: const Icon(
              Icons.close,
              size: 24,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  void _onPress(String text) {
    switch (text) {
      case '推流链接':
        break;
      case '镜头':
        break;
      case '录像':
        break;
      case '更多功能':
        print('更多功能');
        // showMaterialModalBottomSheet<dynamic>(
        //     context: context,
        //     backgroundColor: DSColors.black.withOpacity(0.3),
        //     builder: (BuildContext context) {
        //       return _buildMoreBar();
        //     });
        break;
      case '禁言':
        break;
      case '商品':
        break;
      case '开始直播':
        break;
      case '聊天室':
        break;
      case '视频':
        break;
      case '录播管理':
        break;
      case '权限管理':
        break;
      case '美颜':
        break;
      case '横竖屏':
        break;
      case '账户':
        break;
      case '清晰度':
        break;
      case '设置':
        break;
    }
    // Navigator.pop(context);
  }
}
