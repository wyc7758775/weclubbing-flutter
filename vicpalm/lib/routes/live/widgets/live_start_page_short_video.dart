import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/short_video_widgets/recorder.dart';
import 'package:flutter/material.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 直播-主播端直播开始界面-短视频标签页
class LiveStartPageShortVideo extends StatefulWidget {
  ///
  const LiveStartPageShortVideo({Key? key}) : super(key: key);

  @override
  _LiveStartPageShortVideoState createState() =>
      _LiveStartPageShortVideoState();
}

class _LiveStartPageShortVideoState extends State<LiveStartPageShortVideo> {
  /// 短视频控制器
  final _shortVideoController = Get.find<LiveStartShortVideoController>();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        LiveShortVideoRecorder(
          shouldAutoPreviewVideo: true,
          shouldPreviewVideoLoop: true,
          onEntitySaving: (
            BuildContext context,
            AssetEntity asset,
          ) async {
            _shortVideoController.setShortVideoUploadItemByAsset(asset);
          },
          onError: (
            Object error,
            StackTrace? stackTrace,
          ) {
            Logger().debug(
              'LiveShortVideoRecorder',
              error: error,
              stackTrace: stackTrace,
            );
            DSToast.show(text: '录制短视频失败');
          },
        ),
      ],
    );
  }
}

///
class DefaultCameraPickerTextDelegate implements CameraPickerTextDelegate {
  ///
  factory DefaultCameraPickerTextDelegate() => _instance;

  DefaultCameraPickerTextDelegate._internal();

  static final DefaultCameraPickerTextDelegate _instance =
      DefaultCameraPickerTextDelegate._internal();

  @override
  String confirm = '确认';

  @override
  String shootingTips = '长按摄像';

  @override
  String loadFailed = '加载失败';
}
