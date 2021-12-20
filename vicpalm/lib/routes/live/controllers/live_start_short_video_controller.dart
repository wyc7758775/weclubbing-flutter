import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/commons/short_video_utils.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/live_start_short_video_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 短视频控制器
class LiveStartShortVideoController extends GetxController
    with LiveStartShortVideoService {
  /// 构造
  LiveStartShortVideoController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 草稿数量
  int get draftCount => _draftCount.value;
  final _draftCount = 0.obs;

  /// 草稿视频
  String get draftVideo => _draftVideo.value;
  final _draftVideo = ''.obs;

  /// 草稿视频图片
  String get draftVideoImage => _draftVideoImage.value;
  final _draftVideoImage = ''.obs;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    getShortVideoDraftInfo();
  }

  /// 清除草稿数据
  void clearDraft() {
    _draftCount(0);
    _draftVideo('');
    _draftVideoImage('');
  }

  /// 获取短视频草稿信息
  Future<void> getShortVideoDraftInfo({
    bool forceRefresh = false,
  }) async {
    if (_userController.merchantCodeValid) {
      final _result = await getShortVideoDraftInfoService(
        merchantCode: _userController.merchantCode!,
        forceRefresh: forceRefresh,
      );
      if (_result != null) {
        final _count = _result.count ?? 0;
        if (_count != draftCount) {
          _draftCount(_count);
        }
        if (_count == 0) {
          clearDraft();
          return;
        }
        if (_result.jsonUrl != null && _result.jsonUrl!.isNotEmpty) {
          final _videoUrl = _result.jsonUrl!.videoUrl;
          if (_videoUrl != null &&
              _videoUrl.isNotEmpty &&
              _videoUrl != draftVideo) {
            _draftVideo(_videoUrl);
          }
          final _videoImageUrl = _result.jsonUrl!.imageUrl;
          if (_videoImageUrl != null &&
              _videoImageUrl.isNotEmpty &&
              _videoImageUrl != draftVideo) {
            _draftVideoImage(_videoImageUrl);
          }
        }
      }
    }
  }

  ///  删除短视频
  Future<void> shortVoidDelete({required String id}) async {
    final result = await deleteVoid(id: id);
    DSToast.show(text: result?.message);
  }
}
