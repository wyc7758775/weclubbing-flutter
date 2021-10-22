import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/get_video_plaza_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player_list_controller.dart';
import 'package:flutter/material.dart';

///
class EnterpriseVideoListItem extends StatelessWidget {
  ///
  const EnterpriseVideoListItem({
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
    return Stack(
      children: [
        Container(
          width: 120,
          height: 120,
          color: Colors.blue,
        )
      ],
    );
  }
}
