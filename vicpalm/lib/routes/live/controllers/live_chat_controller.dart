import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/im_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_chat_send_product_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_chat_send_red_envelope_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/controllers/controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 自定义消息类型
class LiveChatCustomMessageEvent {
  /// 商品消息
  static const product = 'product';

  /// 红包消息
  static const redEnvelope = 'red_envelope';
}

/// 控制器
class LiveChatController extends GetxController
    implements EMChatManagerListener, EMChatRoomEventListener {
  /// 初始化
  LiveChatController();

  /// IM控制器
  final _imController = Get.find<IMController>();

  /// socket控制器
  final _socketController = Get.find<WBSocketController>();

  /// 列表滚动控制器
  final scrollController = ScrollController();

  /// 文本输入控制器
  final textController = TextEditingController();

  /// 键盘焦点控制器
  final focusNode = FocusNode();

  /// 当前会话
  EMConversation get conversation => _conversation.value;
  final _conversation = EMConversation().obs;

  /// 是否初始化
  final isInit = false.obs;

  /// 是否滚动到底部
  bool get isScrollEnd => _isScrollEnd.value;
  final _isScrollEnd = true.obs;

  /// 聊天记录
  List<EMMessage> get messages => _messages;
  final _messages = <EMMessage>[].obs;

  /// 红包记录
  List<LiveChatSendRedEnvelopeEntity> get redEnvelopes => _redEnvelopes;
  final _redEnvelopes = <LiveChatSendRedEnvelopeEntity>[].obs;

  /// 初始化
  Future<void> init(String roomId) async {
    EMConversation? _conv;
    try {
      await EMClient().chatRoomManager.joinChatRoom(roomId);
      _conv = await EMClient().chatManager.getConversation(
            roomId,
            type: EMConversationType.ChatRoom,
          );
    } catch (error, stackTrace) {
      Logger().debug(
        'getConversation',
        error: error,
        stackTrace: stackTrace,
      );
    }
    if (_conv != null) {
      _conversation(_conv);
      EMClient().chatManager.addListener(this);
      EMClient().chatRoomManager.addChatRoomChangeListener(this);
      isInit(true);
    }
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(() {
      final _nextIsScrollEnd =
          scrollController.position.maxScrollExtent == scrollController.offset;
      if (_nextIsScrollEnd != isScrollEnd) {
        _isScrollEnd(_nextIsScrollEnd);
      }
    });
    focusNode.addListener(() {
      // 若滚动视图处于最底部并且键盘弹起，则滚动到底部
      if (focusNode.hasFocus && isScrollEnd) {
        scrollToEnd();
      }
    });
    _socketController.onGroup((old, next, json) {
      if (conversation.id != null &&
          next.textData != null &&
          next.textData!['typeCode'] != null &&
          next.textData!['typeCode'] == 'gift' &&
          next.sid != null) {
        final _id = next.sid.toString();
        // 去重
        if (redEnvelopes.indexWhere((e) => e.id == _id) == -1) {
          final _redEnvelope = LiveChatSendRedEnvelopeEntity()
              .fromJson(next.textData!)
            ..id = next.sid.toString();
          final _message = EMMessage.createCustomSendMessage(
            username: conversation.id!,
            event: LiveChatCustomMessageEvent.redEnvelope,
            params: next.textData,
            chatType: EMMessageChatType.ChatRoom,
          );
          // 添加到消息记录
          _message
            ..serverTime = _message.localTime
            ..conversationId = conversation.id
            ..direction = EMMessageDirection.RECEIVE
            ..from = _redEnvelope.fromUserId
            ..hasRead = true
            ..hasReadAck = true
            ..status = EMMessageStatus.SUCCESS;
          _setMessages([_message]);
          // 添加到红包记录
          _redEnvelopes.add(_redEnvelope);
        }
        return true;
      }
      return false;
    });
  }

  /// 初始化
  @override
  void onClose() {
    super.onClose();
    scrollController.dispose();
    textController.dispose();
    focusNode.dispose();
    if (conversation.id != null) {
      EMClient().chatRoomManager.leaveChatRoom(conversation.id!);
      EMClient().chatManager.removeListener(this);
      EMClient().chatRoomManager.removeChatRoomListener(this);
    }
  }

  /// 发送文本消息
  Future<void> sendTextMessage() async {
    final _text = textController.text.trim();
    if (conversation.id != null && _text.isNotEmpty && _imController.isSignIn) {
      textController.clear();
      try {
        final _message = EMMessage.createTxtSendMessage(
          username: conversation.id!,
          content: _text,
          chatType: EMMessageChatType.ChatRoom,
        );
        _sendMessages([_message]);
      } catch (error, stackTrace) {
        Logger().debug(
          'sendTextMessage',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }

  /// 发送商品消息
  Future<void> sendProductMessage(LiveChatSendProductEntity value) async {
    if (conversation.id != null &&
        _imController.isSignIn &&
        value.id != null &&
        value.code != null) {
      final _cancelToast = DSToast.show(type: DSToastType.loading);
      try {
        final _message = EMMessage.createCustomSendMessage(
          username: conversation.id!,
          event: LiveChatCustomMessageEvent.product,
          params: value.toJson(),
          chatType: EMMessageChatType.ChatRoom,
        );
        await _sendMessages([_message]);
        await _cancelToast();
        DSToast.show(text: '发送成功');
        return;
      } catch (error, stackTrace) {
        Logger().debug(
          'sendProductMessage',
          error: error,
          stackTrace: stackTrace,
        );
      }
      await _cancelToast();
      DSToast.show(text: '发送失败');
    }
  }

  /// 滚动到最底部
  void scrollToEnd() {
    SchedulerBinding.instance!.addPostFrameCallback((_) {
      scrollController.jumpTo(scrollController.position.maxScrollExtent);
    });
  }

  /// 发送消息
  Future<void> _sendMessages(List<EMMessage> messages) async {
    if (messages.isNotEmpty) {
      _setMessages(messages, isSend: true);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      for (final e in messages) {
        await EMClient().chatManager.sendMessage(e);
      }
    }
  }

  /// 更新消息记录及排序
  void _setMessages(
    List<EMMessage> messages, {
    bool isSend = false,
  }) {
    final _nextMessages = [...messages, ..._messages];
    // 去除无用消息
    _nextMessages.removeWhere((e) =>
        e.conversationId == null ||
        e.conversationId != conversation.id ||
        e.to == null ||
        e.to != conversation.id ||
        e.body == null ||
        e.chatType != EMMessageChatType.ChatRoom);
    // 排序
    _nextMessages.sort((a, b) => a.localTime.compareTo(b.localTime));
    // 重置
    _messages.assignAll(_nextMessages);
    // 若滚动视图处于最底部或者发送，则滚动到底部
    if (isScrollEnd || isSend) {
      scrollToEnd();
    }
  }

  /// 收到消息[messages]
  @override
  void onMessagesReceived(List<EMMessage> messages) {
    final _list = <EMMessage>[];
    for (final e in messages) {
      if (conversation.id != null &&
          e.to != null &&
          e.to == conversation.id &&
          !e.isFromMe) {
        _list.add(e);
      }
    }
    if (_list.isNotEmpty) {
      _setMessages(_list);
    }
  }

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
}
