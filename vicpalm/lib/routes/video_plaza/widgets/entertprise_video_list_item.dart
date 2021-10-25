import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/get_video_plaza_list_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';

///
class EnterpriseVideoListItem extends StatelessWidget {
  ///
  ///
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
    final List images = Commons.getGoodsImg(item.orderEvent!.image ?? "");
    // final map = json.decode(item.jsonUrl.toString()) as Map<String, dynamic>;
    // final _result = map['image'] as String;
    Map<String, dynamic> map;
    List<dynamic> _result = <dynamic>[''];
    try {
      final map = json.decode(item.jsonUrl ?? '') as Map<String, String>;
      final _result = map['image'] as List<dynamic>;
    } catch (e) {
      Logger().debug("json转换异常${e.toString()}");
    }
    return Stack(
      children: [
        Container(
            // width: 120,
            //height: 120,
            color: Colors.blue,
            child: DSImage.network(_result[0] as String))
      ],
    );
  }
}
