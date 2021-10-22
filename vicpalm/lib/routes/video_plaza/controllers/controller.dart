import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/get_video_plaza_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/models/bvideo_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/services/service.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/index.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class VideoPlazaController extends GetxController with VideoPlazaService {
  /// 初始化
  VideoPlazaController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 列表控制器
  final listController = DSListController<GetVideoPlazaListItem>();

  /// 列表播放控制器
  AliPlayerListController? aliPlayerListController;

  /// 获取视频广场列表
  Future<DSListRequestNetworkResult<GetVideoPlazaListItem>>
      getVideoPlazaListByPageIndex(int index) async {
    final _result = await getVideoPlazaListService(index: index, limit: 20);
    final _list = _result.data?.xList ?? [];
    final _arr = <GetVideoPlazaListItem>[];
    for (final e in _list) {
      if (e.id != null) {
        String? _url;
        if (e.url != null && e.url!.isNotEmpty) {
          _url = e.url!.split('|').first;
        } else {
          final _video =
              _getJsonUrl(e).firstWhereOrNull((e) => e.type == 'video');
          if (_video?.value != null) {
            _url = _video!.value!.split('|').first;
          }
        }
        if (_url != null) {
          e.url = _url;
          aliPlayerListController?.aliPlayer
              .addUrlSource(url: e.url!, uid: e.id!.toString());
          _arr.add(e);
        }
      }
    }
    return DSListRequestNetworkResult<GetVideoPlazaListItem>(
      noMore: _arr.isEmpty,
      data: _arr,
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

  Future<BvideoListEntity> getbvideolist({required String code}) async {
    var temp = await bebvideo(merchantCode: code);
    return temp ?? BvideoListEntity();
  }
}
