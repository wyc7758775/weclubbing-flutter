import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/short_video_widgets/merchan_info_row.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/short_video_widgets/video_item.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 直播-主播端直播开始界面-视频列表
class LiveStartPageShortVideoList extends StatefulWidget {
  ///
  const LiveStartPageShortVideoList({Key? key}) : super(key: key);

  @override
  _LiveStartPageShortVideoListState createState() =>
      _LiveStartPageShortVideoListState();
}

class _LiveStartPageShortVideoListState
    extends State<LiveStartPageShortVideoList>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  /// 短视频控制器
  final _shortVideoController = Get.find<LiveStartShortVideoController>();

  /// 短视频列表控制器
  final _shortVideoListController =
      Get.find<LiveStartShortVideoListController>();

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: context.color_white,
      resizeToAvoidBottomInset: false,
      body: DSList<LiveGetShortVideoListItem>.sliver(
        listController:
            _shortVideoListController.shortVideoListControllerOfStartPage,
        header: _draftItem,
        listType: DSListType.waterfallFlowView,
        waterfallFlowMainAxisSpacing: 12,
        waterfallFlowCrossAxisSpacing: 12,
        waterfallFlowCrossAxisCount: 3,
        requestNetworkData: _shortVideoListController.getShortVideoList,
        itemBuilder: (LiveGetShortVideoListItem item, int index) => DSTouchable(
            onPress: () async {
              await Get.toNamed<dynamic>(
                LiveShortVideoPageKeys.liveShortVideoPreviewPage,
                arguments: item,
              )!
                  .then((dynamic value) {
                if (value != null) {
                  _shortVideoListController.refreshShortVideoListOfStartPage();
                }
              });
            },
            child: LiveShortVideoListItemWidget(item: item, index: index)),
        sliversBuilder: (context, list) {
          return [
            DSSliverNavBar(
              titleText: '视频列表',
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
              padding: const EdgeInsets.only(top: 12, left: 12, right: 12),
              sliver: list,
            ),
          ];
        },
      ),
    );
  }

  Widget get _draftItem {
    return DSTouchable(
      onPress: () {
        Get.toNamed<void>(LiveShortVideoPageKeys.liveShortVideoDraftListPage);
      },
      child: Obx(() {
        final _draftVideoImage = _shortVideoController.draftVideoImage;
        final _draftCount = _shortVideoController.draftCount;
        return Container(
          height: 168,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.hardEdge,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (_draftVideoImage.isNotEmpty)
                DSImage.network(
                  _draftVideoImage,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.fill,
                ),
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: context.color_black_50,
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('草稿箱', style: context.t14.color_white(context)),
                  const SizedBox(height: 4),
                  Text(
                    '$_draftCount个视频',
                    style: context.t11.color_white(context),
                  ),
                ],
              )
            ],
          ),
        );
      }),
    );
  }
}
