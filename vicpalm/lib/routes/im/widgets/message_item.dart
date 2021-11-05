import 'dart:io';
import 'dart:math';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_detail_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/special_text/special_text_span_builder.dart';
import 'package:extended_text/extended_text.dart';
import 'package:flutter/material.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 消息单项
class IMMessageItem extends StatefulWidget {
  /// 构造
  const IMMessageItem({
    Key? key,
    required this.message,
    required this.index,
    this.onRefresh,
  }) : super(key: key);

  /// 消息
  final EMMessage message;

  /// 下标
  final int index;

  /// 下标
  final VoidCallback? onRefresh;

  @override
  _IMMessageItemState createState() => _IMMessageItemState();
}

class _IMMessageItemState extends State<IMMessageItem>
    implements EMMessageStatusListener {
  final _chatDetailController = Get.find<IMChatDetailController>();

  bool get _isFromMe => widget.message.isFromMe;

  String getStatusText() {
    final _prefix = _isFromMe ? '发送' : '接收';
    final _showProgress = widget.message.body!.type == EMMessageBodyType.FILE ||
        widget.message.body!.type == EMMessageBodyType.IMAGE ||
        widget.message.body!.type == EMMessageBodyType.VIDEO;
    switch (widget.message.status) {
      case EMMessageStatus.CREATE:
      case EMMessageStatus.PROGRESS:
        final _text = '$_prefix中';
        if (_showProgress) {
          return '$_text ${widget.message.progress}%';
        }
        return _text;
      case EMMessageStatus.SUCCESS:
        return '$_prefix成功';
      case EMMessageStatus.FAIL:
        return '$_prefix失败';
    }
  }

  @override
  void initState() {
    super.initState();
    widget.message.addMessageStatusListener(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    widget.message.dispose();
    widget.message.addMessageStatusListener(this);
  }

  @override
  void didUpdateWidget(oldWidget) {
    super.didUpdateWidget(oldWidget);
    widget.message.dispose();
    widget.message.addMessageStatusListener(this);
  }

  @override
  void dispose() {
    super.dispose();
    widget.message.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.message.body == null) {
      return const SizedBox.shrink();
    }
    Widget? _widget;
    switch (widget.message.body!.type) {
      case EMMessageBodyType.TXT:
        _widget = getTextWidget();
        break;
      case EMMessageBodyType.IMAGE:
        _widget = getImageWidget();
        break;
      case EMMessageBodyType.VIDEO:
        _widget = getVideoWidget();
        break;
      case EMMessageBodyType.LOCATION:
        _widget = getLocationWidget();
        break;
      case EMMessageBodyType.VOICE:
        _widget = getVoiceWidget();
        break;
      case EMMessageBodyType.FILE:
        _widget = getFileWidget();
        break;
      case EMMessageBodyType.CMD:
        _widget = getCmdWidget();
        break;
      case EMMessageBodyType.CUSTOM:
        _widget = getCustomWidget();
        break;
    }
    if (_widget == null) {
      return const SizedBox.shrink();
    }
    final _avatar = Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.hardEdge,
    );
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8, bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!_isFromMe) _avatar,
          Expanded(
            child: Container(
              margin: EdgeInsets.only(
                left: !_isFromMe ? 8 : 44,
                right: _isFromMe ? 8 : 44,
              ),
              child: Column(
                crossAxisAlignment: _isFromMe
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  if (widget.message.from != null &&
                      widget.message.from!.isNotEmpty)
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 8, right: 8, bottom: 4),
                      child: Text(
                        widget.message.from!,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  DSBubbleTheme.merge(
                    data: DSBubbleThemeData(
                      borderWidth: 0,
                      arrowHeight: 8,
                      arrowWidth: 8,
                      arrowRadius: 2,
                      arrowOffset: 8,
                      radius: 8,
                      padding: const EdgeInsets.all(4),
                      backgroundColor:
                          _isFromMe ? CustomTheme.secondary : CustomTheme.white,
                    ),
                    child: DSBubble(
                      arrow: _isFromMe
                          ? DSBubbleArrow.rightTop
                          : DSBubbleArrow.leftTop,
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: _widget,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8, right: 8, top: 4),
                    child: Text(
                      getStatusText(),
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_isFromMe) _avatar,
        ],
      ),
    );
  }

  /// 文字
  Widget? getTextWidget() {
    final _messageBody = widget.message.body! as EMTextMessageBody;
    if (_messageBody.content == null || _messageBody.content!.isEmpty) {
      return null;
    }
    return ExtendedText(
      _messageBody.content!,
      style: CustomTheme.title3,
      specialTextSpanBuilder:
          CustomSpecialTextSpanBuilder.defaultCustomSpecialTextSpanBuilder,
      selectionEnabled: true,
      selectionWidthStyle: BoxWidthStyle.max,
      selectionHeightStyle: BoxHeightStyle.max,
      selectionControls: _chatDetailController.textSelectionControls,
    );
  }

  /// 图片
  Widget? getImageWidget() {
    final _messageBody = widget.message.body! as EMImageMessageBody;
    Widget? _image;
    if (_messageBody.thumbnailLocalPath != null) {
      _image = DSImage.file(
        File(_messageBody.thumbnailLocalPath!),
        width: 100,
        height: 100,
        fit: BoxFit.cover,
      );
    } else if (_messageBody.thumbnailRemotePath != null) {
      _image = DSImage.network(
        _messageBody.thumbnailRemotePath!,
        width: 100,
        height: 100,
        fit: BoxFit.cover,
      );
    }
    if (_image == null) {
      return null;
    }
    return DSTouchable(
      onPress: () {},
      child: SizedBox(
        width: 100,
        height: 100,
        child: _image,
      ),
    );
  }

  /// 视频
  Widget? getVideoWidget() {
    final _messageBody = widget.message.body! as EMVideoMessageBody;
    Widget? _image;
    if (_messageBody.thumbnailLocalPath != null) {
      _image = DSImage.file(
        File(_messageBody.thumbnailLocalPath!),
        width: 100,
        height: 100,
        fit: BoxFit.cover,
      );
    } else if (_messageBody.thumbnailRemotePath != null) {
      _image = DSImage.network(
        _messageBody.thumbnailRemotePath!,
        width: 100,
        height: 100,
        fit: BoxFit.cover,
      );
    }
    if (_image == null) {
      return null;
    }
    return DSTouchable(
      onPress: () {},
      child: SizedBox(
        width: 100,
        height: 100,
        child: Stack(
          alignment: Alignment.center,
          children: [
            _image,
            const Icon(
              Icons.play_arrow_rounded,
              color: Colors.white,
              size: 48,
            ),
          ],
        ),
      ),
    );
  }

  /// 位置
  Widget? getLocationWidget() {
    return const SizedBox.shrink();
  }

  /// 语音
  Widget? getVoiceWidget() {
    final _messageBody = widget.message.body! as EMVoiceMessageBody;
    final _d = _messageBody.duration ?? 2;
    final _w = max<double>(
      36,
      min<double>(MediaQuery.of(context).size.width / 2, _d * 20),
    );
    return DSTouchable(
      onPress: () async {
        _chatDetailController.startPlayVoice(
          localPath: _messageBody.localPath,
          remotePath: _messageBody.remotePath,
          whenFinished: () {},
        );
      },
      child: SizedBox(
        width: _w,
        height: 24,
        child: Row(
          mainAxisAlignment:
              _isFromMe ? MainAxisAlignment.end : MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$_d"',
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
            ),
            // const Icon(
            //   Icons.record_voice_over_sharp,
            //   color: Colors.white,
            //   size: 16,
            // ),
          ],
        ),
      ),
    );
  }

  /// 文件
  Widget? getFileWidget() {
    return const SizedBox.shrink();
  }

  /// 命令
  Widget? getCmdWidget() {
    return const SizedBox.shrink();
  }

  /// 自定义
  Widget? getCustomWidget() {
    return const SizedBox.shrink();
  }

  /// 消息进度
  @override
  void onProgress(int progress) {
    debugPrint('progress: $progress, message: ${widget.message}');
    _refresh();
  }

  /// 消息发送失败
  @override
  void onError(EMError error) {
    debugPrint('error: $error, message: ${widget.message}');
    _refresh();
  }

  /// 消息发送成功
  @override
  void onSuccess() {
    debugPrint('onSuccess message: ${widget.message}');
    _refresh();
  }

  /// 消息已读
  @override
  void onReadAck() {
    debugPrint('onReadAck message: ${widget.message}');
    _refresh();
  }

  /// 消息已送达
  @override
  void onDeliveryAck() {
    debugPrint('onDeliveryAck message: ${widget.message}');
    _refresh();
  }

  /// 消息状态发生改变
  @override
  void onStatusChanged() {
    debugPrint('onStatusChanged message: ${widget.message}');
    _refresh();
  }

  /// 局部刷新
  void _refresh() {
    widget.onRefresh?.call();
  }
}
