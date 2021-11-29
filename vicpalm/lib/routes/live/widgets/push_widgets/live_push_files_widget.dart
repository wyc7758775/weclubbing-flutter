import 'dart:convert';
import 'dart:math';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_get_file_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/models/socket_push_to_group_model.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 直播资料库
class LivePushFilesWidget extends GetView<LivePushController> {
  static DSOverlayFutureFunc? _cancel;

  /// 显示
  static Future<void> show() async {
    await hide();
    _cancel = DSPopup.show(
      child: const LivePushFilesWidget(),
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
  const LivePushFilesWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.color_white,
      height: min(500, MediaQuery.of(context).size.height * 2 / 3),
      child: Column(
        children: [
          Container(
            height: 48,
            alignment: Alignment.center,
            child: Text('资料库', style: context.t18),
          ),
          Expanded(
            child: DSList<LivePushGetFileListItem>.list(
              header: _headerBuilder(context),
              requestNetworkData: controller.getFilePagingList,
              frameRendering: true,
              frameRenderingPlaceholderBuilder:
                  _frameRenderingPlaceholderBuilder,
              itemBuilder: (item, index) => _itemBuilder(context, item, index),
            ),
          ),
        ],
      ),
    );
  }

  Widget? _headerBuilder(BuildContext context) {
    return Obx(() {
      final _item = controller.pushFile;
      if (_item.id == null) {
        return const SizedBox.shrink();
      }
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 36,
            padding: EdgeInsets.only(left: context.wbSize.iconSize12),
            alignment: Alignment.centerLeft,
            child: Text('首页展示', style: context.t16),
          ),
          _itemBuilder(context, _item, 0, fromHeader: true),
          Container(height: 4, color: context.color_grey5),
          Container(
            height: 36,
            padding: EdgeInsets.only(left: context.wbSize.iconSize12),
            alignment: Alignment.centerLeft,
            child: Text('文件列表', style: context.t16),
          ),
        ],
      );
    });
  }

  Widget _itemBuilder(
    BuildContext context,
    LivePushGetFileListItem item,
    int index, {
    bool fromHeader = false,
  }) {
    final _time = item.modifiedTime ?? item.createdTime;
    final _timeString = _time != null
        ? DateTime.fromMillisecondsSinceEpoch(_time)
            .format(format: 'yyyy-MM-dd')
        : '';
    return Stack(
      children: [
        Container(
          height: 64 + context.wbSize.s8 * 2,
          padding: EdgeInsets.symmetric(
            horizontal: context.wbSize.iconSize12,
            vertical: context.wbSize.s8,
          ),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 0.5,
                color: context.color_grey5,
              ),
            ),
          ),
          child: Row(
            children: [
              _itemImageBuilder(item),
              SizedBox(width: context.wbSize.iconSize12),
              Expanded(
                child: SizedBox(
                  height: 56,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            item.title ?? '',
                            style: context.t16,
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            _timeString,
                            style: context.t13.color_grey3(context),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: GestureDetector(
            onTap: () {
              if (fromHeader) {
                controller.pushFile = LivePushGetFileListItem();
                return;
              }
              _pushToGroup(item);
            },
            child: Padding(
              padding: EdgeInsets.all(context.wbSize.s12),
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  border: Border.all(
                    width: 1,
                    color: context.color_primary,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: fromHeader
                    ? Icon(
                        Icons.close,
                        size: 14,
                        color: context.color_primary,
                      )
                    : Text(
                        '推',
                        style: context.t14.color_primary(context),
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _itemImageBuilder(LivePushGetFileListItem item) {
    return DSImage.asset(
      'assets/images/live/live_buttom_player.png',
      width: 64,
      height: 64,
    );
  }

  Widget _frameRenderingPlaceholderBuilder(
      LivePushGetFileListItem item, int index) {
    return const SizedBox.shrink();
  }

  /// [WBSocketController] 推送
  Future<void> _pushToGroup(LivePushGetFileListItem item) async {
    DSOverlayFutureFunc? _cancelToast;
    bool _success = false;
    try {
      final _groupId = Get.find<LiveStartPushController>().chatroomData.id;
      if (_groupId == null || _groupId.isEmpty) {
        return;
      }
      _cancelToast = DSToast.show(type: DSToastType.loading);
      final _text = json.encode(item.toJson());
      _success = await Get.find<WBSocketController>().pushToGroup(
        WBSocketPushToGroupModel.needResponse(
          groupId: _groupId,
          text: _text,
        ),
      );
    } catch (error, stackTrace) {
      Logger().error(
        'live push file error',
        error: error,
        stackTrace: stackTrace,
      );
    }
    if (_success) {
      controller.pushFile = item;
    }
    await _cancelToast?.call();
    DSToast.show(text: '推送${_success ? '成功' : '失败'}');
  }
}
