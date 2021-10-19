import 'package:com_weclubbing_vicpalm/routes/home/models/get_video_plaza_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/widgets/video_plaza_list_item_controls.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

///
class VideoPlazaListItem extends StatelessWidget {
  ///
  const VideoPlazaListItem({
    Key? key,
    required this.aliPlayerListController,
    required this.item,
    required this.index,
    required this.active,
    required this.isFirstRenderShow,
  }) : super(key: key);

  /// 播放器控制器
  final AliPlayerListController aliPlayerListController;

  /// 数据
  final GetVideoPlazaListItem item;

  /// 下标
  final int index;

  /// 是否活动
  final bool active;

  /// 第一帧是否显示
  final bool isFirstRenderShow;

  @override
  Widget build(BuildContext context) {
    final _w = MediaQuery
        .of(context)
        .size
        .width;
    final _h = MediaQuery
        .of(context)
        .size
        .height;
    return Container(
      width: _w,
      height: _h,
      alignment: Alignment.center,
      child: Stack(
        children: [
          Offstage(
            offstage: active && isFirstRenderShow,
            child: Container(
              width: _w,
              height: _h,
              alignment: Alignment.center,
              child: DSImage.network(
                OssHelper.snapshotVideo(
                  item.url!,
                  t: 0,
                  force: true,
                ),
                width: _w,
                height: _h,
              ),
            ),
          ),
          if (active)
            Container(
              width: _w,
              height: _h,
              alignment: Alignment.center,
              child: VideoPlazaListItemControls(
                playerController: aliPlayerListController,
                index: index,
                active: active,
              ),
            ),
        ],
      ),
    );
  }
}
