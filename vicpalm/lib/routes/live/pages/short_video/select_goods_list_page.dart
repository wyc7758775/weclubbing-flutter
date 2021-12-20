import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_goods_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/short_video_widgets/goods_item.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/short_video_widgets/merchan_info_row.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';

/// 直播-短视频选择商品列表
@GetXRouteGetPage(
    name: LiveShortVideoPageKeys.liveShortVideoSelectGoodsListPage)
class LiveShortVideoSelectGoodsListPage extends StatefulWidget {
  ///
  const LiveShortVideoSelectGoodsListPage({Key? key}) : super(key: key);

  @override
  _LiveShortVideoSelectGoodsListPageState createState() =>
      _LiveShortVideoSelectGoodsListPageState();
}

class _LiveShortVideoSelectGoodsListPageState
    extends State<LiveShortVideoSelectGoodsListPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  /// 短视频控制器
  final _shortVideoController = Get.find<LiveStartShortVideoController>();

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
          Expanded(
            child: Obx(() {
              final _selectedGoods = _shortVideoController.selectedGoods;
              return DSList<LiveGetShortVideoGoodsListItem>.sliver(
                listType: DSListType.waterfallFlowView,
                waterfallFlowMainAxisSpacing: 12,
                waterfallFlowCrossAxisSpacing: 12,
                waterfallFlowCrossAxisCount: 2,
                requestNetworkData:
                    _shortVideoListController.getShortVideoGoodsList,
                itemBuilder: (LiveGetShortVideoGoodsListItem item, int index) {
                  final _selected = _selectedGoods.id != null &&
                      item.id != null &&
                      _selectedGoods.id == item.id;
                  return GestureDetector(
                    onTap: () {
                      _shortVideoController.toggleSelectedGoods(item);
                    },
                    child: LiveShortVideoGoodsListItemWidget(
                      selectable: true,
                      selected: _selected,
                      item: item,
                      index: index,
                    ),
                  );
                },
                sliversBuilder: (context, list) {
                  return [
                    DSSliverNavBar(
                      titleText: '选择商品',
                      showSafeArea: true,
                      toolbarHeight: 44,
                      toolbarActiveBackgroundColor: const Color(0xff252537),
                      toolbarInactiveBackgroundColor: const Color(0xff252537),
                      toolbarInactiveIconColor: context.color_white,
                      toolbarActiveIconColor: context.color_white,
                      toolbarInactiveTextColor: context.color_white,
                      toolbarActiveTextColor: context.color_white,
                      background: Container(
                        padding: EdgeInsets.only(
                          top: MediaQuery.of(context).padding.top + 44,
                        ),
                        color: const Color(0xff252537),
                        alignment: Alignment.bottomLeft,
                        child: const LiveShortVideoMerchantInfoRowWidget(),
                      ),
                    ),
                    SliverPadding(
                      padding:
                          const EdgeInsets.only(top: 12, left: 12, right: 12),
                      sliver: list,
                    ),
                  ];
                },
              );
            }),
          ),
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
                onPress: _shortVideoController.confirmSelectedGoods,
                mainAxisSize: MainAxisSize.max,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
