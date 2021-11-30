import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 直播-主播端-预播管理
class LivePushTabBarProductsclass extends StatefulWidget {
  static DSOverlayFutureFunc? _cancel;

  /// 显示
  static Future<void> show() async {
    await hide();
    _cancel = DSPopup.show(
      child: const LivePushTabBarProductsclass(),
      onCloseEnd: () async {
        _cancel = null;
      },
    );
  }

  /// 隐藏
  static Future<void> hide() async {
    if (_cancel != null) {
      try {
        await _cancel!();
      } catch (_) {}
      _cancel = null;
    }
  }

  ///
  const LivePushTabBarProductsclass({Key? key}) : super(key: key);

  @override
  _LivePushTabBarProductsclassState createState() =>
      _LivePushTabBarProductsclassState();
}

class _LivePushTabBarProductsclassState
    extends State<LivePushTabBarProductsclass>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  final _liveStartController = Get.find<LiveStartPushController>();

  /// 控制器
  final _livePushController = Get.find<LivePushController>();

  /// 标签控制器
  late TabController _tabController;

  ///
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
        length: _liveStartController.tabBarList.length, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _getContent();
  }

  Widget _getContent() {
    return Container(
      height: 500,
      color: Colors.white,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: Column(
          children: [
            SizedBox(
              height: 50,
              child: Padding(
                padding: const EdgeInsets.only(left: CustomTheme.space16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "商品列表",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    )
                  ],
                ),
              ),
            ),
            if (_liveStartController.tabList.length > 1)
              DSTabBarTheme.merge(
                data: DSTabBarThemeData(
                  indicatorColor: CustomTheme.primary,
                  labelColor: CustomTheme.primary,
                  unselectedLabelColor: CustomTheme.black.withOpacity(0.7),
                ),
                child: DSTabBar(
                  controller: _tabController,
                  tabs: _liveStartController.tabBarList,
                  indicatorWeight: 6,
                  onTap: _handleTabBarTap,
                ),
              ),
            // if (_liveStartController.tabList.length > 1)
            Expanded(
              child: DSTabBarView(
                controller: _tabController,
                children: _liveStartController.tabBarViewList,
              ),
            ),
          ],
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
