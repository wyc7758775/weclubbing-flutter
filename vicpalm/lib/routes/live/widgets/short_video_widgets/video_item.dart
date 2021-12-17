import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/commons/short_video_utils.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 短视频-列表项
class LiveShortVideoListItemWidget extends StatelessWidget {
  /// 构造
  const LiveShortVideoListItemWidget({
    Key? key,
    this.selectable = false,
    this.selected = false,
    required this.item,
    required this.index,
  }) : super(key: key);

  ///
  final bool selectable;

  ///
  final bool selected;

  ///
  final LiveGetShortVideoListItem item;

  ///
  final int index;

  @override
  Widget build(BuildContext context) {
    final _videoImageUrl = item.videoImageUrl;
    final _isDraft = item.isDraft == 1;
    final _status = item.status;
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(
          LiveShortVideoPageKeys.liveShortVideoPreviewPage,
          arguments: item,
        );
      },
      child: Container(
        height: 168,
        decoration: BoxDecoration(
          color: context.color_grey5,
          borderRadius: BorderRadius.circular(12),
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (_videoImageUrl != null && _videoImageUrl.isNotEmpty)
              DSImage.network(
                _videoImageUrl,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.fill,
              ),
            Positioned(
              bottom: 0,
              left: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: context.color_black_50,
                  borderRadius:
                      const BorderRadius.only(topRight: Radius.circular(12)),
                ),
                child: Row(
                  children: [
                    /// 非草稿
                    if (!_isDraft)
                      if (_status != null)
                        if (_status == 0 || _status == -1)
                          Text(
                            _status == 0 ? '审核中' : '审核不通过',
                            style: context.t11.color_white(context),
                          )
                        else if (item.playVolume != null &&
                            item.playVolume! > 0) ...[
                          Icon(
                            Icons.play_arrow_rounded,
                            size: 12,
                            color: context.color_white,
                          ),
                          Text(
                            item.playVolume! > 10000
                                ? '${item.playVolume! ~/ 10000}w'
                                : item.playVolume.toString(),
                            style: context.t11.color_white(context),
                          )
                        ],
                    if (_isDraft)
                      if (selectable)
                        Icon(
                          selected
                              ? Icons.check_circle_outline
                              : Icons.circle_outlined,
                          size: 20,
                          color: context.color_white,
                        ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
