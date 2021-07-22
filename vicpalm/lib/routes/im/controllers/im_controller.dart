import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_chat_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/im_conversations_entity.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';

import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';

import 'package:com_weclubbing_vicpalm/routes/im/services/im_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class IMController extends GetxController
    with IMService
    implements EMConnectionListener, EMChatManagerListener {
  /// 初始化
  IMController();

  /// 会话列表控制器
  final conversationListController = DSListController<IMConversationEntity>();

  /// 账号是否可用
  bool get accountAvailable => imAuth.userId != null && imAuth.password != null;

  /// 环信 id
  String? get id => EMClient.getInstance.currentUsername;

  /// 环信 版本
  String? get version => EMClient.getInstance.flutterSDKVersion;

  /// 环信是否登录
  bool get isConnected => _connected.value;
  final _connected = EMClient.getInstance.connected.obs;

  /// 环信是否登录
  bool get isSignIn => _isSignIn.value;
  final _isSignIn = (EMClient.getInstance.isLoginBefore ?? false).obs;

  /// 错误代码
  int get errorCode => _errorCode.value;
  final _errorCode = 0.obs;

  /// 会话列表
  List<IMConversationEntity> get conversations => _conversations.toList();
  final _conversations = <IMConversationEntity>[].obs;

  /// 会话详情列表
  List<GetImChatListResponseData> get conversationInfoList =>
      _conversationInfoList.toList();
  final _conversationInfoList = <GetImChatListResponseData>[].obs;

  /// 是否需要获取会话列表
  bool _shouldGetConversations = true;

  /// 初始化
  Future<void> init() async {
    await getIMAuth();
    await getSelfIMInfo();
    // 配置环信
    final options = EMOptions(appKey: AppConfig.easeMobAppKey);
    options.debugModel = Env.isDebug;
    // final config = EMPushConfig();
    // // 配置推送信息
    // config
    //   // 苹果推送
    //   ..enableAPNs('')
    //   // 谷歌推送
    //   ..enableFCM('')
    //   // 华为推送
    //   ..enableHWPush()
    //   // 魅族推送
    //   ..enableMeiZuPush('', '')
    //   // 小米推送
    //   ..enableMiPush('', '')
    //   // oppo 推送
    //   ..enableOppPush('', '')
    //   // vivo 推送
    //   ..enableVivoPush();
    // options.pushConfig = config;
    // 初始化环信
    await EMClient.getInstance.init(options);
    // 连接监听
    EMClient.getInstance.addConnectionListener(this);
    // 收消息监听
    EMClient.getInstance.chatManager.addListener(this);
  }

  /// 初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    await init();
    await signInEaseMod();
    refreshConversations();
  }

  /// 初始化
  @override
  void onClose() {
    super.onClose();
    EMClient.getInstance.removeConnectionListener(this);
    EMClient.getInstance.chatManager.removeListener(this);
  }

  /// 连接成功
  @override
  void onConnected() {
    _connected(true);
    _errorCode(0);
  }

  /// 连接失败
  @override
  void onDisconnected(int? code) {
    _connected(false);
    _errorCode(code ?? 0);
    setShouldGetConversations(value: true);
  }

  /// 收到消息
  @override
  void onMessagesReceived(List<EMMessage> messages) {
    Logger().info('onMessagesReceived');
    refreshConversations();
  }

  /// 收到cmd消息
  @override
  void onCmdMessagesReceived(List<EMMessage> messages) {
    Logger().info('onCmdMessagesReceived');
  }

  /// 收到消息已读
  @override
  void onMessagesRead(List<EMMessage> messages) {
    Logger().info('onMessagesRead');
  }

  /// 收到消息已送达
  @override
  void onMessagesDelivered(List<EMMessage> messages) {
    Logger().info('onMessagesDelivered');
  }

  /// 收到消息被撤回
  @override
  void onMessagesRecalled(List<EMMessage> messages) {
    Logger().info('onMessagesRecalled');
  }

  /// 会话列表变化
  @override
  void onConversationsUpdate() {
    Logger().info('onConversationsUpdate');
    setShouldGetConversations(value: true);
    conversationListController.silentRefresh();
  }

  /// 会话已读`from`是已读的发送方, `to`是已读的接收方
  @override
  void onConversationRead(String? from, String? to) {
    Logger().info('onConversationRead');
  }

  /// 登录环信
  Future<bool> signInEaseMod() async {
    if (accountAvailable) {
      try {
        final _imId = await EMClient.getInstance.login(
          imAuth.userId!,
          imAuth.password!,
        );
        _isSignIn(EMClient.getInstance.isLoginBefore);
        return _imId != null;
      } on EMError catch (error, stackTrace) {
        Logger().debug(
          'signInEaseMod',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return false;
  }

  /// 退出环信
  Future<bool> signOutEaseMod() async {
    _isSignIn(false);
    try {
      return (await EMClient.getInstance.logout()) ?? false;
    } catch (error, stackTrace) {
      Logger().debug(
        'signOutEaseMod',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 设置是否需要更新会话列表
  void setShouldGetConversations({bool value = false}) {
    if (value != _shouldGetConversations) {
      _shouldGetConversations = value;
    }
  }

  /// 获取会话详情缓存键
  String getConversationInfoCacheKey(String id) {
    return 'IM_CONVERSATION_INFO_OF_$id';
  }

  /// 获取内存 [conversationInfoList] 会话详情
  GetImChatListResponseData? getConversationInfoById(String id) {
    return conversationInfoList.firstWhereOrNull(
            (GetImChatListResponseData e) => e.id == id || e.groupId == id) ??
        const ApiClientResult<GetImChatListResponseData>()
            .dataFromCache(cacheKey: getConversationInfoCacheKey(id));
  }

  // /// 设置会话详情 [conversationInfoList]
  // void setConversationInfoToList(GetImChatListResponseData info) {
  //   if (info.id != null) {
  //     final _index = conversationInfoList
  //         .indexWhere((GetImChatListResponseData e) => e.id == info.id);
  //     if (_index >= 0) {
  //       _conversationInfoList[_index] = info;
  //       _conversationInfoList.assignAll(_conversationInfoList.toList());
  //     } else {
  //       _conversationInfoList.add(info);
  //     }
  //   }
  // }

  // /// 设置会话 [conversations]
  // void setConversations(IMConversationEntity item) {
  //   if (item.id != null) {
  //     final _index =
  //         conversations.indexWhere((IMConversationEntity e) => e.id == item.id);
  //     if (_index >= 0) {
  //       conversations[_index] = item;
  //       conversations.assignAll(conversations.toList());
  //     } else {
  //       conversations.add(item);
  //     }
  //   }
  // }

  /// 获取会话列表结果
  DSListRequestNetworkResult<IMConversationEntity> _getConversationsResult(
      int pageIndex) {
    return DSListRequestNetworkResult<IMConversationEntity>(
      noMore: pageIndex != 1,
      data: pageIndex != 1 ? null : conversations,
    );
  }

  /// 获取会话列表
  Future<DSListRequestNetworkResult<IMConversationEntity>> getConversations(
      [int pageIndex = 1]) async {
    if (!_shouldGetConversations) {
      return _getConversationsResult(pageIndex);
    }
    if (!isSignIn || !isConnected) {
      final _result = await signInEaseMod();
      if (!_result) {
        return _getConversationsResult(pageIndex);
      }
    }
    if (pageIndex == 1) {
      try {
        // 获取环信会话列表
        final _emList = await EMClient.getInstance.chatManager
            .loadAllConversations(); // getConversationsFromServer
        // 新的会话列表
        final _conversationMap = <String, IMConversationEntity>{};
        final _nextConversations = <IMConversationEntity>[];
        // 新的会话详情列表
        final _nextConversationInfoList = <GetImChatListResponseData>[];
        // 参数
        final _params = <Map<String, dynamic>>[];
        for (final _item in _emList) {
          if (_item.id != '' && _item.type != null) {
            // 缓存的会话详情
            final _info = getConversationInfoById(_item.id);
            // 若缓存的会话详情存在，则不从服务器获取
            if (_info != null) {
              _conversationMap[_item.id] = IMConversationEntity(
                id: _item.id,
                type: EMConversation.typeToInt(_item.type),
                emcType: _item.type,
                conversation: _item,
                info: _info,
              );
              continue;
            }
            _params.add(<String, dynamic>{
              'id': _item.id,
              'type': EMConversation.typeToInt(_item.type)
            });
          }
        }
        // 从服务器获取会话详情列表
        List<GetImChatListResponseData> _imConversations = [];
        if (_params.isNotEmpty) {
          _imConversations = await getIMConversations(json.encode(_params));
        }
        // 生成会话列表
        for (final _e in _emList) {
          if (_e.id != '' && _e.type != null) {
            // 复用
            if (_conversationMap[_e.id] != null) {
              _nextConversations.add(_conversationMap[_e.id]!);
              continue;
            }
            // 查找服务器返回的会话详情列表
            final _c = _imConversations
                .firstWhereOrNull((e) => e.id == _e.id || e.groupId == _e.id);
            // 若存在则缓存
            if (_c != null) {
              /// 缓存
              ApiClientResult<GetImChatListResponseData>(data: _c)
                  .toCache(cacheKey: getConversationInfoCacheKey(_e.id));
              _nextConversationInfoList.add(_c);
            }
            // 添加会话列表
            _nextConversations.add(
              IMConversationEntity(
                id: _e.id,
                type: EMConversation.typeToInt(_e.type),
                emcType: _e.type,
                conversation: _e,
                info: _c,
              ),
            );
          }
        }
        // 更新
        _conversations.assignAll(_nextConversations);
        _conversationInfoList.addAll(_nextConversationInfoList);
      } on EMError catch (error, stackTrace) {
        Logger().debug(
          'getConversations',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    setShouldGetConversations();
    return _getConversationsResult(pageIndex);
  }

  /// 刷新会话列表
  Future<void> refreshConversations() async {
    setShouldGetConversations(value: true);
    conversationListController.silentRefresh();
  }
}
