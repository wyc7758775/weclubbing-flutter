import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/im_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/chat_detail.dart';
import 'package:com_weclubbing_vicpalm/routes/im/widgets/send.dart';
import 'package:com_weclubbing_vicpalm/routes/im/widgets/text_selection_controls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:logger/logger.dart' as logger;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class IMChatDetailController extends GetxController
    implements EMChatManagerListener, EMChatRoomEventListener {
  /// 初始化
  IMChatDetailController();

  final _imController = Get.find<IMController>();

  /// 列表控制器
  final listController = DSListController<EMMessage>();

  /// 列表滚动控制器
  final scrollController = ScrollController();

  /// 文本输入控制器
  final textController = TextEditingController();

  /// 文本选择控制器
  final textSelectionControls = IMTextSelectionControls();

  /// 键盘焦点控制器
  final focusNode = FocusNode();

  /// 音频格式
  final _voiceCodec = Codec.aacADTS;

  /// 语音播放控制器
  FlutterSoundPlayer? voicePlayer =
      FlutterSoundPlayer(logLevel: logger.Level.nothing);

  /// 语音录制控制器
  FlutterSoundRecorder? voiceRecorder =
      FlutterSoundRecorder(logLevel: logger.Level.nothing);

  /// 语音录制回调
  StreamSubscription? _voiceRecorderSubscription;

  /// 语音录制结果
  RecordingDisposition get voiceRecordingDisposition =>
      _voiceRecordingDisposition.value;
  final _voiceRecordingDisposition =
      RecordingDisposition(Duration.zero, null).obs;

  /// 语音播放控制器是否初始化
  bool get isVoicePlayerInit => _isVoicePlayerInit.value;
  final _isVoicePlayerInit = false.obs;

  /// 语音录制控制器是否初始化
  bool get isVoiceRecorderInit => _isVoiceRecorderInit.value;
  final _isVoiceRecorderInit = false.obs;

  /// 发送组件
  IMChatSendWidgetState? sendState;

  /// 路由参数
  late IMChatDetailPageProps args;

  /// 当前会话
  EMConversation get conversation => _conversation.value;
  final _conversation = EMConversation().obs;

  /// 群昵称
  final groupName = ''.obs;

  /// 禁止群成员聊天
  final _switchBanValue = false.obs;

  /// 屏蔽群信息
  final _switchShieldingValue = false.obs;

  /// 禁止群成员聊天
  bool get switchBanValue => _switchBanValue.value;

  set switchBanValue(bool value) {
    _switchBanValue(value);
  }

  /// 屏蔽群信息
  bool get switchShieldingValue => _switchShieldingValue.value;

  set switchShieldingValue(bool value) {
    _switchShieldingValue(value);
  }

  /// 修改群昵称
  String get changeGroupName => groupName.value;

  set changeGroupName(String name) {
    groupName(name);
  }

  /// 初始化
  Future<void> _init() async {
    args = Get.arguments as IMChatDetailPageProps;
    EMConversation? _conv;
    try {
      _conv = await EMClient().chatManager.getConversation(
            args.id,
            // TODO: 单聊、群聊
            type: EMConversationType.GroupChat, // Chat
          );
    } catch (error, stackTrace) {
      Logger().debug(
        'chatDetail getConversation',
        error: error,
        stackTrace: stackTrace,
      );
    }
    if (_conv == null || _conv.id != args.id) {
      Get.back<void>();
      return;
    }
    _conversation(_conv);
    EMClient().chatManager.addListener(this);
    EMClient().chatRoomManager.addChatRoomChangeListener(this);
    Future<void>.delayed(const Duration(milliseconds: 250)).then((value) {
      try {
        _conv!.markAllMessagesAsRead();
      } catch (error, stackTrace) {
        Logger().debug(
          'chatDetail markAllMessagesAsRead',
          error: error,
          stackTrace: stackTrace,
        );
      }
    });
  }

  Future<void> _initSound() async {
    Future<void>.delayed(const Duration(milliseconds: 250)).then((value) {
      try {
        voicePlayer!
            .openAudioSession(focus: AudioFocus.requestFocusAndStopOthers)
            .then((value) {
          _isVoicePlayerInit(true);
        });
        // final status = await Permission.microphone.request();
        // if (status != PermissionStatus.granted) {
        //   throw RecordingPermissionException('Microphone permission not granted');
        // }
        voiceRecorder!
            .openAudioSession(focus: AudioFocus.requestFocusAndStopOthers)
            .then((value) {
          _isVoiceRecorderInit(true);
          voiceRecorder!
              .setSubscriptionDuration(const Duration(milliseconds: 100));
          _voiceRecorderSubscription = voiceRecorder!.onProgress?.listen((e) {
            debugPrint('voice record: $e');
            _voiceRecordingDisposition(e);
          });
        });
      } catch (error, stackTrace) {
        Logger().debug(
          'initSound',
          error: error,
          stackTrace: stackTrace,
        );
      }
    });
  }

  Future<void> _closeSound() async {
    if (!voicePlayer!.isStopped) {
      stopPlayVoice();
    }
    if (!voiceRecorder!.isStopped) {
      stopRecorderVoice();
    }
    Future<void>.delayed(const Duration(milliseconds: 250)).then((value) {
      try {
        voicePlayer!.closeAudioSession();
        voicePlayer = null;
        _voiceRecorderSubscription!.cancel();
        _voiceRecorderSubscription = null;
        voiceRecorder!.closeAudioSession();
        voiceRecorder = null;
      } catch (error, stackTrace) {
        Logger().debug(
          'closeSound',
          error: error,
          stackTrace: stackTrace,
        );
      }
    });
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    _init();
    _initSound();
  }

  /// 初始化
  @override
  Future<void> onClose() async {
    super.onClose();
    scrollController.dispose();
    textController.dispose();
    focusNode.dispose();
    _closeSound();
  }

  /// 收到消息[messages]
  @override
  void onMessagesReceived(List<EMMessage> messages) {}

  /// 收到cmd消息[messages]
  @override
  void onCmdMessagesReceived(List<EMMessage> messages) {}

  /// 收到[messages]消息已读
  @override
  void onMessagesRead(List<EMMessage> messages) {}

  /// 收到[messages]消息已送达
  @override
  void onMessagesDelivered(List<EMMessage> messages) {}

  /// 收到[messages]消息被撤回
  @override
  void onMessagesRecalled(List<EMMessage> messages) {}

  /// 会话列表变化
  @override
  void onConversationsUpdate() {}

  /// 会话已读`from`是已读的发送方, `to`是已读的接收方
  @override
  void onConversationRead(String from, String to) {}

  /// id是[roomId],名称是[roomName]的聊天室被销毁
  @override
  void onChatRoomDestroyed(String roomId, String roomName) {}

  /// 有用户[participant]加入id是[roomId]的聊天室
  @override
  void onMemberJoined(String roomId, String participant) {}

  /// 有用户[participant]离开id是[roomId]，名字是[roomName]的聊天室
  @override
  void onMemberExited(String roomId, String roomName, String participant) {}

  /// 用户[participant]被id是[roomId],名称[roomName]的聊天室删除
  @override
  void onRemovedFromChatRoom(
      String roomId, String roomName, String participant) {}

  /// id是[roomId]的聊天室禁言列表[mutes]有增加
  @override
  void onMuteListAdded(String roomId, List mutes, String expireTime) {}

  /// id是[roomId]的聊天室禁言列表[mutes]有减少
  @override
  void onMuteListRemoved(String roomId, List mutes) {}

  /// id是[roomId]的聊天室增加id是[admin]管理员
  @override
  void onAdminAdded(String roomId, String admin) {}

  /// id是[roomId]的聊天室移除id是[admin]管理员
  @override
  void onAdminRemoved(String roomId, String admin) {}

  /// id是[roomId]的聊天室所有者由[oldOwner]变更为[newOwner]
  @override
  void onOwnerChanged(String roomId, String newOwner, String oldOwner) {}

  /// id是[roomId]的聊天室公告变为[announcement]
  @override
  void onAnnouncementChanged(String roomId, String announcement) {}

  /// 会话类型转消息类型
  EMMessageChatType get _messageType {
    switch (conversation.type) {
      case EMConversationType.Chat:
        return EMMessageChatType.Chat;
      case EMConversationType.GroupChat:
        return EMMessageChatType.GroupChat;
      case EMConversationType.ChatRoom:
        return EMMessageChatType.ChatRoom;
    }
  }

  /// 滚动到首条消息
  void scrollToFirst() {
    scrollController.jumpTo(0);
  }

  /// 发送文本消息
  Future<void> sendTextMessage(String text) async {
    final _text = text.trim();
    if (_text.isNotEmpty && _imController.isSignIn) {
      final _textMessage = EMMessage.createTxtSendMessage(
        username: conversation.id!,
        content: _text,
      );
      _textMessage.chatType = _messageType;
      try {
        final _message = await EMClient().chatManager.sendMessage(_textMessage);
        listController.insert(0, _message);
        scrollToFirst();
      } catch (error, stackTrace) {
        Logger().debug(
          'chatDetail sendTextMessage',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }

  /// 发送语言消息
  Future<void> sendVoiceMessage(String path, double time) async {
    if (_imController.isSignIn) {
      final _voiceMessage = EMMessage.createVoiceSendMessage(
        username: conversation.id!,
        filePath: path,
        duration: time.toInt(),
        displayName: '',
      );
      _voiceMessage.chatType = _messageType;
      try {
        final _message =
            await EMClient().chatManager.sendMessage(_voiceMessage);
        listController.insert(0, _message);
        scrollToFirst();
      } catch (error, stackTrace) {
        Logger().debug(
          'chatDetail sendVoiceMessage',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }

  /// 消息标记
  EMMessage? _startMessage;

  /// 分页加载消息
  Future<DSListRequestNetworkResult<EMMessage>> requestMessages(
      int _pageIndex) async {
    if (_pageIndex == 1) {
      _startMessage = null;
    }
    final _list = await _loadMessages();
    return DSListRequestNetworkResult<EMMessage>(
      data: _list.reversed.toList(),
      noMore: _list.isEmpty,
    );
  }

  /// 下拉加载更多消息
  Future<List<EMMessage>> _loadMessages({int count = 20}) async {
    final _startMsgId = _startMessage?.msgId ?? '';
    List<EMMessage> _list = [];
    try {
      _list = await conversation.loadMessages(
        startMsgId: _startMsgId,
        loadCount: count,
      );
      if (_list.isNotEmpty) {
        _startMessage = _list.first;
      }
      return _list;
    } on EMError catch (error, stackTrace) {
      Logger().debug(
        'chatDetail loadMessages',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _list;
  }

  /// 开始播放语音
  Future<Duration?> startPlayVoice(
    String path, {
    TWhenFinished? whenFinished,
  }) async {
    /// TODO 请求系统权限
    if (_isVoicePlayerInit.value) {
      try {
        if (!voiceRecorder!.isStopped) {
          await stopRecorderVoice();
        }
        if (!voicePlayer!.isStopped) {
          await stopPlayVoice();
        }
        return voicePlayer!.startPlayer(
          fromURI: path,
          codec: _voiceCodec,
          whenFinished: whenFinished,
        );
      } catch (error, stackTrace) {
        Logger().debug(
          'startPlayVoice',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }

  /// 停止播放语音
  Future<void> stopPlayVoice() async {
    try {
      return voicePlayer!.stopPlayer();
    } catch (error, stackTrace) {
      Logger().debug(
        'stopPlayVoice',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 开始录制语音
  Future<String?> startRecordVoice({String? path}) async {
    /// TODO 请求系统权限
    try {
      if (!voicePlayer!.isStopped) {
        await stopPlayVoice();
      }
      if (!voiceRecorder!.isStopped) {
        await stopRecorderVoice();
      }
      final _tempDir = await getTemporaryDirectory();
      final _path = path ?? '${_tempDir.path}/${const Uuid().v4()}.aac';
      await voiceRecorder!.startRecorder(toFile: _path, codec: _voiceCodec);
      return _path;
    } catch (error, stackTrace) {
      Logger().debug(
        'startRecordVoice',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 停止录制语音
  Future<String?> stopRecorderVoice() async {
    try {
      return voiceRecorder!.stopRecorder();
    } catch (error, stackTrace) {
      Logger().debug(
        'stopRecorderVoice',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
