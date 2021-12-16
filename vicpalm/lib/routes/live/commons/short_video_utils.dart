import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_list_entity.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// 视频列表项扩展
extension LiveShortVideoJsonUrlExtension on String {
  /// 视频
  Map<String, dynamic>? get video {
    if (isNotEmpty) {
      try {
        final _list = json.decode(this) as List<dynamic>?;
        if (_list != null && _list.isNotEmpty) {
          return (_list.firstWhereOrNull((dynamic e) =>
                  e != null && e is Map && e['type'] == 'video') as Map?)
              ?.cast<String, dynamic>();
        }
      } catch (_) {}
    }
  }

  /// 视频链接
  String? get videoUrl {
    return (video?['value'] as String?)?.split('|').first;
  }

  /// 视频封面链接
  String? get imageUrl {
    final _video = video;
    String? _url = (_video?['image'] as String?);
    if (_url == null && videoUrl != null) {
      return OssHelper.snapshotVideo(videoUrl!);
    }
    return _url;
  }
}

/// 视频列表项扩展
extension LiveGetShortVideoListItemExtension on LiveGetShortVideoListItem {
  /// 视频链接
  String? get videoUrl {
    String? _url = url;
    if (_url != null && _url.isNotEmpty) {
      return _url;
    }
    if (jsonUrl != null) {
      return jsonUrl!.videoUrl;
    }
  }

  /// 视频封面链接
  String? get videoImageUrl {
    String? _url = coverImg;
    if (_url != null && _url.isNotEmpty) {
      return _url;
    }
    if (jsonUrl != null) {
      return jsonUrl!.imageUrl;
    }
  }
}
