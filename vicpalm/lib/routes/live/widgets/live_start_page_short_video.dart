import 'package:flutter/material.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

/// 直播-主播端直播开始界面-短视频标签页
class LiveStartPageShortVideo extends StatefulWidget {
  ///
  const LiveStartPageShortVideo({Key? key}) : super(key: key);

  @override
  _LiveStartPageShortVideoState createState() =>
      _LiveStartPageShortVideoState();
}

class _LiveStartPageShortVideoState extends State<LiveStartPageShortVideo> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CameraPicker(
          enableRecording: true,
          onlyEnableRecording: true,
          textDelegate: DefaultCameraPickerTextDelegate(),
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
