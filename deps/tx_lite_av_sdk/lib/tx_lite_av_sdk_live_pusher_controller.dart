part of 'tx_lite_av_sdk.dart';

/// 推流控制器
class TxLiteAvSdkLivePusherController {
  /// 构造
  TxLiteAvSdkLivePusherController();

  /// 原生数据通道
  late MethodChannel channel;

  /// 开启预览
  Future<int?> startPreview() async {
    await [Permission.camera].request();
    return channel.invokeMethod<int>('startPreview');
  }

  /// 停止预览
  Future<void> stopPreview() async {
    return channel.invokeMethod('stopPreview');
  }

  /// 开启推流
  Future<int?> startPush(String rtmpURL) async {
    return channel.invokeMethod<int>(
      'startPush',
      {"rtmpURL": rtmpURL},
    );
  }

  /// 停止推流
  Future<void> stopPush() async {
    return channel.invokeMethod('stopPush');
  }

  /// 纯音频推流，只有在调用 startPusher 前设置才会生效
  ///
  /// `enable` [bool] 是否打开，默认不打开
  Future<void> enablePureAudioPush(bool enable) async {
    return channel.invokeMethod(
      'enablePureAudioPush',
      {"enable": enable},
    );
  }

  /// 设定画面清晰度
  ///
  /// 参考https://cloud.tencent.com/document/product/454/9868#.E8.AE.BE.E5.AE.9A.E5.BB.BA.E8.AE.AE
  ///
  /// 参数：
  ///
  /// `quality` [int]&[TxLiteAvSdkDEFVideoQuality] 画面清晰度
  ///
  /// `adjustBitrate` [bool] 弱网状态时降低画质，提高流畅度
  ///
  /// `adjustResolution` [bool] 已废弃
  ///
  /// 参数设定建议 [TxLiteAvSdkDEFVideoQuality]
  /// 应用场景	    quality	                                                        adjustBitrate   adjustResolution
  /// 秀场直播	    VIDEO_QUALITY_HIGH_DEFINITION 或 VIDEO_QUALITY_SUPER_DEFINITION	NO	            NO
  /// 手游直播	    VIDEO_QUALITY_SUPER_DEFINITION                                  YES	            NO
  /// 连麦（主画面）	VIDEO_QUALITY_LINKMIC_MAIN_PUBLISHER	                          YES	            NO
  /// 连麦（小画面）	VIDEO_QUALITY_LINKMIC_SUB_PUBLISHER	                            NO	            NO
  /// 蓝光直播	    VIDEO_QUALITY_ULTRA_DEFINITION	                                NO	            NO
  Future<void> setVideoQuality(
    int quality, {
    bool adjustBitrate = true,
    // bool adjustResolution = false,
  }) async {
    assert(quality >=
            TxLiteAvSdkDEFVideoQuality.VIDEO_QUALITY_STANDARD_DEFINITION &&
        quality <=
            TxLiteAvSdkDEFVideoQuality.VIDEO_QUALITY_LINKMIC_SUB_PUBLISHER);
    return channel.invokeMethod('setVideoQuality', {
      "quality": quality,
      "adjustBitrate": adjustBitrate,
      "adjustResolution": false
    });
  }

  /// 美颜
  ///
  /// 参数：
  ///
  /// `style`           [int]&[TxLiteAvSdkDEFBeautyStyle] 美颜算法  0：光滑  1：自然  2：朦胧
  /// `beautyLevel`     [int] 磨皮等级  取值为 0-9，取值为 0 时代表关闭美颜效果，默认值：0，即关闭美颜效果
  /// `whiteningLevel`  [int] 美白等级  取值为 0-9，取值为 0 时代表关闭美白效果，默认值：0，即关闭美白效果
  /// `ruddyLevel`      [int] 红润等级  取值为 0-9，取值为 0 时代表关闭红润效果，默认值：0，即关闭红润效果
  Future<void> setBeautyFilter(
    int style, {
    int beautyLevel = 0,
    int whiteningLevel = 0,
    int ruddyLevel = 0,
  }) async {
    assert(style >= TxLiteAvSdkDEFBeautyStyle.BEAUTY_STYLE_SMOOTH &&
        style <= TxLiteAvSdkDEFBeautyStyle.BEAUTY_STYLE_HAZY);
    assert(beautyLevel >= 0 && beautyLevel <= 9);
    assert(whiteningLevel >= 0 && whiteningLevel <= 9);
    assert(ruddyLevel >= 0 && ruddyLevel <= 9);
    return channel.invokeMethod(
      'setBeautyFilter',
      {
        "style": style,
        "beautyLevel": beautyLevel,
        "whiteningLevel": whiteningLevel,
        "ruddyLevel": ruddyLevel,
      },
    );
  }

  /// 切换前后摄像头
  Future<int?> switchCamera() async {
    return channel.invokeMethod<int>('switchCamera');
  }

  /// 查询当前是否为前置摄像头。
  Future<bool?> isFrontCamera() async {
    return channel.invokeMethod<bool>('isFrontCamera');
  }

  /// 打开或关闭闪光灯，仅在当前是后置摄像头时有效
  ///
  /// 参数：
  ///
  /// `enable` [bool] 是否开启，默认关闭
  Future<void> turnOnFlashLight(bool enable) async {
    return channel.invokeMethod(
      'turnOnFlashLight',
      {"enable": enable},
    );
  }

  /// 调整摄像头的焦距，取值范围即为 1 - 5
  ///
  /// 参数：
  ///
  /// `zoom` [int] 焦距，默认值为1
  Future<void> setZoom(int zoom) async {
    assert(zoom >= 1 && zoom <= 5);
    return channel.invokeMethod('setZoom', {"zoom": zoom});
  }

  /// 设置曝光比例，取值范围从-1到1
  ///
  /// 参数：
  ///
  /// `exposure` [double] 曝光比例，默认值为0
  // Future<void> setExposureCompensation(int exposure) async {
  //   assert(exposure >= -1 && exposure <= 1);
  //   return channel.invokeMethod(
  //     'setExposureCompensation',
  //     {"exposure": exposure},
  //   );
  // }

  /// 设置视频镜像效果
  ///
  /// `isMirror` [bool] 播放端看到的是不是镜像画面，默认非镜像画面
  Future<void> setMirror(bool isMirror) async {
    return channel.invokeMethod(
      'setMirror',
      {"isMirror": isMirror},
    );
  }

  /// 设置本地摄像头预览画面的旋转方向
  ///
  /// `rotation` [int] 取值为0、90、180、270（其他值无效），默认不旋转
  Future<void> setRenderRotation(int rotation) async {
    assert(
        rotation == 0 || rotation == 90 || rotation == 180 || rotation == 270);
    return channel.invokeMethod(
      'setRenderRotation',
      {"rotation": rotation},
    );
  }

  /// 隐私模式，暂停推流，进入垫片推流状态
  Future<void> pausePush() async {
    return channel.invokeMethod('pausePush');
  }

  /// 隐私模式，恢复推流，结束垫片推流状态
  Future<void> resumePush() async {
    return channel.invokeMethod('resumePush');
  }

  /// 查询是否正在推流。
  Future<bool?> isPublishing() async {
    return channel.invokeMethod<bool>('isPublishing');
  }

  /// 设置手动对焦区域。
  ///
  /// SDK 默认使用摄像头自动对焦功能，您也可以通过 TXLivePushConfig 中的 touchFocus 选项关闭自动对焦，改用手动对焦。 改用手动对焦之后，需要由主播自己单击摄像头预览画面上的某个区域，来手动指导摄像头对焦。
  ///
  /// 早期 SDK 版本仅仅提供了手动和自动对焦的选择开关，并不支持设置对焦位置，3.0版本以后，手动对焦的接口才开放出来。
  Future<void> setFocusPosition(double x, double y) async {
    return channel.invokeMethod(
      'setFocusPosition',
      {"x": x, "y": y},
    );
  }

  // /// 开始录屏推流
  // Future<void> startScreenCapture() async {
  //   return channel.invokeMethod('startScreenCapture');
  // }
  //
  // /// 停止录屏推流
  // Future<void> stopScreenCapture() async {
  //   return channel.invokeMethod('stopScreenCapture');
  // }
}
