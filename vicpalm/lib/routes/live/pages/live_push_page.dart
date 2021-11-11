import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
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
          _buildCompanyBar(),
          _buildClose(),
          _buildBottomBar(),
          _buildRightBar(),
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

  Widget _buildCompanyBar() {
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 208,
                height: 40,
                padding:
                    const EdgeInsets.only(left: 4, right: 8, top: 2, bottom: 2),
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
                      child: DSImage.network('', width: 32, height: 32),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '企业的名字啊',
                            maxLines: 1,
                            style: CustomTheme.title4
                                .copyWith(color: Colors.white),
                          ),
                          Text(
                            '2365热度 | 南宁',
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
                      text: '进入店铺',
                      onPress: () {},
                    )
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Stack(
                    children: [
                      ...List<int>.generate(6, (int index) => index)
                          .map<Widget>(
                            (e) => Container(
                              margin: EdgeInsets.only(left: e * 18),
                              child: Container(
                                width: 26,
                                height: 26,
                                // margin: const EdgeInsets.only(left: -7),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                clipBehavior: Clip.hardEdge,
                              ),
                            ),
                          )
                          .toList(),
                      Container(
                        margin: const EdgeInsets.only(left: 6 * 18),
                        child: Container(
                          width: 26,
                          height: 26,
                          // margin: const EdgeInsets.only(left: -7),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: const Icon(
                            Icons.close,
                            size: 24,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 26,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    margin: const EdgeInsets.only(left: 2),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    clipBehavior: Clip.hardEdge,
                    alignment: Alignment.center,
                    child: Text(
                      '已有5040人浏览',
                      maxLines: 1,
                      style: CustomTheme.caption1.copyWith(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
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
            onPress: () {},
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

  Widget _buildRightBar() {
    return Positioned(
      bottom: 72 + 56,
      right: 0,
      child: SafeArea(
        left: false,
        top: false,
        right: false,
        bottom: true,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          margin: const EdgeInsets.only(right: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DSTouchable(
                onPress: () {},
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        size: 24,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '推流链接',
                      style: CustomTheme.caption2.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              DSTouchable(
                onPress: () {},
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        size: 24,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '镜头',
                      style: CustomTheme.caption2.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              DSTouchable(
                onPress: () {},
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        size: 24,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '录像',
                      style: CustomTheme.caption2.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              DSTouchable(
                onPress: () {},
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        size: 24,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '更多功能',
                      style: CustomTheme.caption2.copyWith(color: Colors.white),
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

  Widget _buildBottomBar() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        color: Colors.black.withOpacity(0.33),
        child: SafeArea(
          left: false,
          top: false,
          right: false,
          bottom: true,
          child: SizedBox(
            height: 72,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                DSTouchable(
                  onPress: () {},
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.play_arrow_rounded,
                        size: 24,
                        color: Colors.white,
                      ),
                      Text(
                        '禁言',
                        style:
                            CustomTheme.caption1.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                DSTouchable(
                  onPress: () {},
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.play_arrow_rounded,
                        size: 24,
                        color: Colors.white,
                      ),
                      Text(
                        '商品',
                        style:
                            CustomTheme.caption1.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                DSTouchable(
                  onPress: () {},
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          border: const Border.fromBorderSide(
                            BorderSide(
                              width: 4,
                              color: Color(0x805E5E5E),
                            ),
                          ),
                        ),
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            color: const Color(0xFF2F95FB),
                          ),
                          child: const Icon(
                            Icons.play_arrow_rounded,
                            size: 36,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                DSTouchable(
                  onPress: () {},
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.play_arrow_rounded,
                        size: 24,
                        color: Colors.white,
                      ),
                      Text('聊天室',
                          style: CustomTheme.caption1
                              .copyWith(color: Colors.white)),
                    ],
                  ),
                ),
                DSTouchable(
                  onPress: () {},
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.play_arrow_rounded,
                        size: 24,
                        color: Colors.white,
                      ),
                      Text(
                        '视频',
                        style:
                            CustomTheme.caption1.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
// import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
// import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_buttom_widgets.dart';
// import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_right_widgets.dart';
// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing_design/widgets/grid/grid.dart';
// import 'package:weclubbing_design/widgets/image/image.dart';

// export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

// /// 直播-主播端直播界面
// @GetXRouteGetPage(name: LivePageKeys.livePush)
// class LivePushPage extends StatefulWidget {
//   ///
//   const LivePushPage({Key? key}) : super(key: key);

//   @override
//   _LivePushPageState createState() => _LivePushPageState();
// }

// class _LivePushPageState extends State<LivePushPage> {
//   @override
//   Widget build(BuildContext context) {
//     return PageWidget(
//       showAppBar: false,
//       body: Container(
//           color: Colors.white,
//           child: Column(children: [
//             Container(
//               color: Colors.orange,
//               height: 80,
//             ),
//             const Expanded(child: LivePushRightWidgets()),
//             const LivePushButtomWidgets(),
//           ])),
//     );
//   }
// }
