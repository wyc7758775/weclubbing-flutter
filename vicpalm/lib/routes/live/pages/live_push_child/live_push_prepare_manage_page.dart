import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepare_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端-预播管理
@GetXRouteGetPage(name: LivePageKeys.livePushPrepare, binding: LivePushBinding)
class LivePushPrepareManagePage extends StatefulWidget {
  ///
  const LivePushPrepareManagePage({Key? key}) : super(key: key);

  @override
  _LivePushPrepareManagePageState createState() =>
      _LivePushPrepareManagePageState();
}

class _LivePushPrepareManagePageState extends State<LivePushPrepareManagePage>
    with WidgetsBindingObserver {
  /// 控制器
  final _livePushController = Get.find<LivePushController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '预播管理',
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: DSList<LivePushPrepareEntity>.list(
            refreshable: true,
            itemBuilder: _itemBuilder,
            requestNetworkData: _livePushController.getRequestRecordingPrecast,
          ),
        ),
        // const IMChatSendWidget(),
      ],
    );
  }

  Widget _placeholderBuilder(LivePushPrepareEntity item, int index) {
    return const SizedBox.shrink();
  }

  Widget _itemBuilder(LivePushPrepareEntity item, int index) {
    return Container(
      // color: Colors.yellow,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 5,
          horizontal: 12,
        ),
        child: Column(
          children: <Widget>[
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
                    cellBackgroundColor: Colors.white,
                    cellTextColor: Colors.white,
                    cellBorderColor: Colors.white.withOpacity(0.04),
                    cellIconSize: 16,
                    cellRightIconColor: Colors.white,
                  ),
                  child: DSCellGroup(
                    border: false,
                    children: [
                      DSCell(
                        leftIconWidget: _imageLeft(item),
                        titleWidget: _titleContent(item),
                        onPress: () => _handlePress(item, index),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Container(
            //   decoration:
            //       BoxDecoration(borderRadius: BorderRadius.circular(100)),
            //   child: DSCell(
            //     leftIconWidget: _imageLeft(item),
            //     titleWidget: _titleContent(item),
            //     onPress: () => _handlePress(item, index),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget _imageLeft(LivePushPrepareEntity item) {
    return Container(
      decoration: BoxDecoration(
        color: CustomTheme.gray_3,
        borderRadius: BorderRadius.circular(
          CustomTheme.borderWidthBase * 4,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: item.bgUrl != null
          ? DSImage.network(
              item.bgUrl ?? '',
              width: 60,
              height: 60,
            )
          : null,
    );
  }

  Widget _titleContent(LivePushPrepareEntity item) {
    return Padding(
      padding: const EdgeInsets.only(left: CustomTheme.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _getTitle(item),
            ],
          ),
        ],
      ),
    );
  }

  Widget _getTitle(LivePushPrepareEntity item) {
    return Expanded(
      child: DSText(
        type: DSTextType.title3,
        softWrap: false,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        data: item.title ?? '',
      ),
    );
  }

  void _handlePress(LivePushPrepareEntity item, int index) {
    // Get.toNamed<void>(
    //   IMPageKeys.imChatDetail,
    //   arguments: IMChatDetailPageProps(
    //     id: item.groupId!,
    //     type: EMConversationType.GroupChat,
    //   ),
    // );
  }
}
