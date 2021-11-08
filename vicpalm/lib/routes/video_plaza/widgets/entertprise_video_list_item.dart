import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/get_video_plaza_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

///
class EnterpriseVideoListItem extends StatelessWidget {
  ///
  const EnterpriseVideoListItem({
    Key? key,
    required this.item,
    required this.index,
    this.onLike,
  }) : super(key: key);

  /// 数据
  final GetVideoPlazaListItem item;

  /// 下标
  final int index;

  /// 关注回调
  final Function(GetVideoPlazaListItem item, int index, bool isLike)? onLike;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 160,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(16),
          right: Radius.circular(16),
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: DSImage.network(
        OssHelper.snapshotVideo(
          item.url!,
          t: 0,
          force: true,
        ),
        fit: BoxFit.fill,
      ),
    );
  }
}
