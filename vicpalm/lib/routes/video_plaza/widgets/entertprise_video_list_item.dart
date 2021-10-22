import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/get_video_plaza_list_response_entity.dart';
import 'package:flutter/material.dart';

///
class EnterpriseVideoListItem extends StatelessWidget {
  ///
  const EnterpriseVideoListItem({
    Key? key,
    required this.item,
    required this.index,
  }) : super(key: key);

  /// 数据
  final GetVideoPlazaListItem item;

  /// 下标
  final int index;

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
