import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/commons/short_video_utils.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/short_video_widgets/video_item.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';

/// 直播-短视频草稿列表
@GetXRouteGetPage(name: LiveShortVideoPageKeys.liveShortVideoDraftListPage)
class LiveShortVideoDraftListPage extends StatefulWidget {
  ///
  const LiveShortVideoDraftListPage({Key? key}) : super(key: key);

  @override
  _LiveShortVideoDraftListPageState createState() =>
      _LiveShortVideoDraftListPageState();
}

class _LiveShortVideoDraftListPageState
    extends State<LiveShortVideoDraftListPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  /// 短视频控制器
  final _shortVideoController = Get.find<LiveStartShortVideoController>();

  /// 短视频列表控制器
  final _shortVideoListController =
      Get.find<LiveStartShortVideoListController>();

  /// 列表控制器
  final _listController = DSListController<LiveGetShortVideoListItem>();

  @override
  void dispose() {
    super.dispose();
    _shortVideoListController.clearShortVideoDraftPage();
    _listController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: context.color_white,
      resizeToAvoidBottomInset: false,
      body: Obx(
        () {
          final _draftCount = _shortVideoController.draftCount;
          final _isDraftListSelectable =
              _shortVideoListController.isDraftListSelectable &&
                  _draftCount > 0;
          final _draftListSelectableList =
              _shortVideoListController.draftListSelectableList;
          final _draftListSelectableListCount = _draftListSelectableList.length;

          final _selectedAll = _draftCount > 0 &&
              _listController.itemCount == _draftListSelectableListCount;

          final _actionText =
              '选择${_isDraftListSelectable ? '($_draftListSelectableListCount)' : ''}';

          return Column(
            children: [
              Expanded(
                child: DSList<LiveGetShortVideoListItem>.sliver(
                  listController: _listController,
                  listType: DSListType.waterfallFlowView,
                  waterfallFlowMainAxisSpacing: 12,
                  waterfallFlowCrossAxisSpacing: 12,
                  waterfallFlowCrossAxisCount: 3,
                  requestNetworkData: (index) =>
                      _shortVideoListController.getShortVideoList(
                    index,
                    isDraft: true,
                  ),
                  itemBuilder: (LiveGetShortVideoListItem item, int index) {
                    final _id = item.id.toString();
                    final _selected = _draftListSelectableList.contains(_id);
                    return GestureDetector(
                      onTap: () {
                        if (_isDraftListSelectable) {
                          _shortVideoListController
                              .toggleDraftListSelectableListItem(_id);
                        } else {
                          _shortVideoController.setShortVideoUploadItemByPath(
                              item.videoUrl ?? '', item);
                        }
                      },
                      child: LiveShortVideoListItemWidget(
                        selectable: _isDraftListSelectable,
                        selected: _selected,
                        item: item,
                        index: index,
                      ),
                    );
                  },
                  sliversBuilder: (context, list) {
                    return [
                      DSSliverNavBar(
                        titleText: '草稿箱($_draftCount)',
                        actions: _draftCount > 0
                            ? [
                                DSButtonTheme.merge(
                                  data: DSButtonThemeData(
                                    buttonNormalTypeBackgroundColor:
                                        Colors.transparent,
                                    buttonNormalTypeColor:
                                        context.color_primary,
                                    buttonNormalTypeHighlightColor:
                                        Colors.transparent,
                                    buttonMediumSizeFontSize:
                                        context.t15.fontSize,
                                  ),
                                  child: DSButton(
                                    text: _actionText,
                                    onPress: _draftCount > 0
                                        ? () {
                                            _shortVideoListController
                                                    .isDraftListSelectable =
                                                !_isDraftListSelectable;
                                          }
                                        : null,
                                  ),
                                ),
                                const SizedBox(width: 12),
                              ]
                            : null,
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
                            top: MediaQuery.of(context).padding.top + 44 + 12,
                            bottom: 12,
                          ),
                          color: const Color(0xff252537),
                          alignment: Alignment.center,
                          child: Text(
                            '温馨提示: 草稿箱中的视频仅对自己可见',
                            style: context.t12.color_white(context),
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding:
                            const EdgeInsets.only(top: 12, left: 12, right: 12),
                        sliver: list,
                      ),
                    ];
                  },
                ),
              ),
              if (_isDraftListSelectable)
                Container(
                  color: const Color(0xff252537),
                  padding: const EdgeInsets.all(12),
                  child: SafeArea(
                    left: false,
                    top: false,
                    right: false,
                    bottom: true,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        DSButtonTheme.merge(
                          data: DSButtonThemeData(
                            buttonNormalTypeBackgroundColor: Colors.transparent,
                            buttonNormalTypeColor: context.color_primary,
                            buttonNormalTypeHighlightColor: Colors.transparent,
                            buttonMediumSizeFontSize: context.t15.fontSize,
                          ),
                          child: DSButton(
                            onPress: () {
                              final _ids = <String>[];
                              if (!_selectedAll) {
                                for (final e in _listController.list) {
                                  if (e.id != null) {
                                    _ids.add(e.id.toString());
                                  }
                                }
                              }
                              _shortVideoListController
                                  .selectDraftListSelectableListItems(_ids);
                            },
                            padding: EdgeInsets.zero,
                            children: [
                              Icon(
                                _selectedAll
                                    ? Icons.check_circle_outline
                                    : Icons.circle_outlined,
                                size: 20,
                                color: context.color_white,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '全选',
                                style: context.t14.color_white(context),
                              ),
                            ],
                          ),
                        ),
                        const Expanded(child: SizedBox.shrink()),
                        DSButton(
                          type: DSButtonType.primary,
                          text: '删除',
                          onPress: _draftListSelectableListCount > 0
                              ? _removeDraft
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  void _removeDraft() {
    DSDialog.show(
      titleText: '删除草稿',
      messageText: '确定删除选中的草稿?',
      onConfirm: () async {
        _shortVideoListController.removeDraft().then((value) {
          if (value) {
            _listController.refresh();
          }
        });
      },
    );
  }
}
