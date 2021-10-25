import 'dart:convert';

import 'package:collection/src/iterable_extensions.dart';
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
    final _jsonUrl = _getJsonUrl(item);
    final _video = _jsonUrl.firstWhereOrNull((e) => e.type == 'video');

    final image = _video?.image ?? _video?.value ?? item.url ?? "";

    // final List images = Commons.getGoodsImg(item.orderEvent!.image ?? "");
    // final map = json.decode(item.jsonUrl.toString()) as Map<String, dynamic>;
    // final _result = map['image'] as String;
    // Map<String, dynamic> map;
    // List<dynamic> _result = <dynamic>[''];
    // try {
    //   final map = json.decode(item.jsonUrl ?? '') as Map<String, String>;
    //   final _result = map['image'] as List<dynamic>;
    // } catch (e) {
    //   Logger().debug("json转换异常${e.toString()}");
    // }
    return Stack(
      children: [
        Container(
            width: 120,
            height: 120,
            color: Colors.blue,
            child: DSImage.network(
              image,
              //fit: BoxFit.fitWidth,
            ))
      ],
    );
  }

  List<GetVideoPlazaListItemJsonUrlItem> _getJsonUrl(
      GetVideoPlazaListItem item) {
    List<dynamic> _urls = <dynamic>[];
    try {
      _urls =
          (json.decode(item.jsonUrl ?? '') as List<dynamic>?) ?? <dynamic>[];
    } catch (_) {}
    final _arr = <GetVideoPlazaListItemJsonUrlItem>[];
    if (_urls.isNotEmpty) {
      for (final _map in _urls) {
        if (_map != null && _map is Map) {
          _arr.add(GetVideoPlazaListItemJsonUrlItem()
              .fromJson(_map as Map<String, dynamic>));
        }
      }
    }
    return _arr;
  }
}
