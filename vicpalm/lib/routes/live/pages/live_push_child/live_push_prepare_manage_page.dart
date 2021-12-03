import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/inre_ward_response.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepares_entity.dart';

import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

import 'live_push_prepare_details_page.dart';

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

class _LivePushPrepareManagePageState extends State<LivePushPrepareManagePage> {
  /// 控制器
  final _livePushController = Get.find<LivePushController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DSNavBar(
        titleText: '预播管理',
        actions: [
          _actions(),
          const SizedBox(
            width: 16,
          )
        ],
      ),
      body: _getContent(context),
    );
  }

  Widget _actions() {
    return DSTouchable(
      onPress: () {
        Get.toNamed<void>(
          LivePageKeys.livePushPrepareDetails,
          arguments: LivePushPrepareDetailsProps(
            pageType: 'add',
          ),
        );
      },
      child: Text(
        "新增",
        style: TextStyle(color: DSColors.blue, fontSize: 14),
      ),
    );
  }

  Widget _getContent(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: DSList<LivePushPreparesList>.list(
            refreshable: true,
            listController: _livePushController.livePushPreparesController,
            itemBuilder: _itemBuilder,
            requestNetworkData: _livePushController.getRequestRecordingPrecast,
          ),
        ),
        // const IMChatSendWidget(),
      ],
    );
  }

  Widget _itemBuilder(LivePushPreparesList item, int index) {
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

  Widget _imageLeft(LivePushPreparesList item) {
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

  Widget _titleContent(LivePushPreparesList item) {
    /// 预播详情时间
    late Duration livePushPrepareTime =
        DateTime.now().millisecondsSinceEpoch.milliseconds;
    if (item.beginTime != null) {
      livePushPrepareTime = Duration(seconds: item.beginTime!);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _imageLeft(item),
            const SizedBox(
              width: 12,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DSText(
                  type: DSTextType.title3,
                  softWrap: false,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  data: item.title ?? '',
                ),
                const SizedBox(
                  height: 20,
                ),
                DSText(
                  type: DSTextType.title3,
                  softWrap: false,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  data: livePushPrepareTime.dateTime
                      .format(format: 'yyyy-MM-dd HH:mm'),
                ),
              ],
            ),
          ],
        ),
        Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              DSTouchable(
                child: Container(
                  width: 36,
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
                        '查看',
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
                onPress: () {
                  DSDialog.show(
                    titleText: '提示',
                    messageText: '是否删除该预播?',
                    confirmText: '删除',
                    onConfirm: () {
                      print('删除');
                      if (item.id != null) {
                        _livePushController
                            .getLoadDeletePrepare(item.id.toString());
                      }
                    },
                  );
                },
                child: Container(
                  width: 36,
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
                        '删除',
                        textAlign: TextAlign.center,
                        style:
                            CustomTheme.caption1.copyWith(color: Colors.blue),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _handlePress(LivePushPreparesList item, int index) {
    Get.toNamed<void>(
      LivePageKeys.livePushPrepareDetails,
      arguments: LivePushPrepareDetailsProps(
        pageType: 'editor',
        prepareItem: item,
      ),
    );
  }
}
