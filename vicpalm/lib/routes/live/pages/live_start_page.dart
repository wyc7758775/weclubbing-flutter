import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/live_start_page_live.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/live_start_page_short_video.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/live_start_page_video_list.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端直播开始界面
/// 视频列表
/// 短视频录制
/// 直播按钮
@GetXRouteGetPage(name: LivePageKeys.liveStart, binding: LiveStartBinding)
class LiveStartPage extends StatefulWidget {
  ///
  const LiveStartPage({Key? key}) : super(key: key);

  @override
  _LiveStartPageState createState() => _LiveStartPageState();
}

class _LiveStartPageState extends State<LiveStartPage>
    with TickerProviderStateMixin {
  /// 标签控制器
  late TabController _tabController;

  /// 标签页列表
  final List<Widget> _tabBarViewList = [
    const LiveStartPageVideoList(),
    const LiveStartPageShortVideo(),
    const LiveStartPageLive(),
  ];

  /// 标签栏列表
  final _tabBarList = <Widget>[
    const DSTabBarTab(text: '视频列表'),
    const DSTabBarTab(text: '短视频'),
    const DSTabBarTab(text: '开直播'),
  ];

  ///
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabBarList.length, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xff252537),
      body: DSTabBarView(
        controller: _tabController,
        physics: const NeverScrollableScrollPhysics(),
        children: _tabBarViewList,
      ),
      bottomNavigationBar: DSTabBarTheme.merge(
        data: DSTabBarThemeData(
          indicatorColor: CustomTheme.white,
          labelColor: CustomTheme.white,
          unselectedLabelColor: CustomTheme.white.withOpacity(0.7),
        ),
        child: DSTabBar(
          controller: _tabController,
          tabs: _tabBarList,
          indicatorWeight: 6,
          onTap: _handleTabBarTap,
        ),
      ),
    );
  }

  ///
  void _handleTabBarTap(int index) {
    if (index != _index) {
      _index = index;
    }
  }
}
