import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_plugin_record/utils/common_toast.dart';

import 'voice_recorder_overlay.dart';

///
class IMVoiceRecorder extends StatefulWidget {
  /// startRecord 开始录制回调  stopRecord回调
  const IMVoiceRecorder({
    Key? key,
    this.onStartRecord,
    this.onStopRecord,
    this.onCancelRecord,
    this.height,
    this.decoration,
    this.margin,
  }) : super(key: key);

  ///
  final VoidCallback? onStartRecord;

  ///
  final Function(String path, double duration)? onStopRecord;

  ///
  final VoidCallback? onCancelRecord;

  ///
  final double? height;

  ///
  final EdgeInsets? margin;

  ///
  final Decoration? decoration;

  @override
  _IMVoiceRecorderState createState() => _IMVoiceRecorderState();
}

class _IMVoiceRecorderState extends State<IMVoiceRecorder> {
  final _imController = Get.find<IMChatDetailController>();

  // 倒计时总时长
  final int _countTotal = 12;
  double started = 0.0;
  double offset = 0.0;
  bool isUp = false;
  String textShow = "按住说话";
  String toastShow = "手指上滑,取消发送";

  // 默认隐藏状态
  bool voiceState = true;

  // FlutterPluginRecord? recordPlugin;
  Timer? _timer;
  int _count = 0;
  OverlayEntry? overlayEntry;

  String _path = '';

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  ///显示录音悬浮布局
  void buildOverLayView(BuildContext context) {
    if (overlayEntry == null) {
      overlayEntry = OverlayEntry(builder: (content) {
        return IMVoiceRecorderOverlay(
          icon: Column(
            children: <Widget>[
              Container(
                margin: const EdgeInsets.only(top: 10),
                child:
                    // _countTotal - _count < 11
                    //     ? Center(
                    //         child: Padding(
                    //           padding: const EdgeInsets.only(bottom: 15.0),
                    //           child: Text(
                    //             (_countTotal - _count).toString(),
                    //             style: const TextStyle(
                    //               fontSize: 70.0,
                    //               color: Colors.white,
                    //             ),
                    //           ),
                    //         ),
                    //       )
                    //     :
                    Obx(() {
                  final _d = _imController.voiceRecordingDisposition;
                  final _v = (_d.decibels ?? 0.0) / 120.0;
                  String _i = "images/voice_volume_1.png";
                  if (_v > 0 && _v < 0.1) {
                    _i = "images/voice_volume_2.png";
                  } else if (_v > 0.2 && _v < 0.3) {
                    _i = "images/voice_volume_3.png";
                  } else if (_v > 0.3 && _v < 0.4) {
                    _i = "images/voice_volume_4.png";
                  } else if (_v > 0.4 && _v < 0.5) {
                    _i = "images/voice_volume_5.png";
                  } else if (_v > 0.5 && _v < 0.6) {
                    _i = "images/voice_volume_6.png";
                  } else if (_v > 0.6 && _v < 0.7) {
                    _i = "images/voice_volume_7.png";
                  } else if (_v > 0.7 && _v < 1) {
                    _i = "images/voice_volume_7.png";
                  }
                  return Image.asset(
                    _i,
                    width: 100,
                    height: 100,
                    package: 'flutter_plugin_record',
                  );
                }),
              ),
              Text(
                toastShow,
                style: const TextStyle(
                  fontStyle: FontStyle.normal,
                  color: Colors.white,
                  fontSize: 14,
                ),
              )
            ],
          ),
        );
      });
      Overlay.of(context)!.insert(overlayEntry!);
    }
  }

  Future<void> showVoiceView() async {
    setState(() {
      textShow = "松开结束";
      voiceState = false;
    });
    // 显示录音悬浮布局
    buildOverLayView(context);
    _imController.startRecordVoice().then((value) {
      if (value == null) {
        /// TODO 开始录音失败
        hideVoiceView();
        return;
      }
      _path = value;
      widget.onStartRecord?.call();
    });
  }

  Future<void> hideVoiceView() async {
    if (_timer!.isActive) {
      if (_count < 1) {
        CommonToast.showView(
            context: context,
            msg: '说话时间太短',
            icon: const Text(
              '!',
              style: TextStyle(fontSize: 80, color: Colors.white),
            ));
        isUp = true;
      }
      _timer?.cancel();
      _count = 0;
    }

    setState(() {
      textShow = "按住说话";
      voiceState = true;
    });

    _imController.stopRecorderVoice().then((value) {
      if (isUp) {
        widget.onCancelRecord?.call();
        return;
      }
      if (widget.onStopRecord != null) {
        widget.onStopRecord!(
          _path,
          _imController.voiceRecordingDisposition.duration.inSeconds.toDouble(),
        );
      }
    });
    if (overlayEntry != null) {
      overlayEntry?.remove();
      overlayEntry = null;
    }
  }

  Future<void> moveVoiceView() async {
    setState(() {
      isUp = started - offset > 100 ? true : false;
      if (isUp) {
        textShow = "松开手指,取消发送";
        toastShow = textShow;
      } else {
        textShow = "松开结束";
        toastShow = "手指上滑,取消发送";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPressStart: (details) {
        started = details.globalPosition.dy;
        _timer = Timer.periodic(const Duration(milliseconds: 1000), (t) {
          _count++;
          if (_count == _countTotal) {
            hideVoiceView();
          }
        });
        showVoiceView();
      },
      onLongPressEnd: (details) {
        hideVoiceView();
      },
      onLongPressMoveUpdate: (details) {
        offset = details.globalPosition.dy;
        moveVoiceView();
      },
      child: Container(
        height: widget.height ?? 60,
        // color: Colors.blue,
        decoration: widget.decoration ??
            BoxDecoration(
              borderRadius: BorderRadius.circular(6.0),
              border: Border.all(width: 1.0, color: Colors.grey.shade200),
            ),
        margin: widget.margin ?? const EdgeInsets.fromLTRB(50, 0, 50, 20),
        child: Center(
          child: Text(
            textShow,
          ),
        ),
      ),
    );
  }
}
