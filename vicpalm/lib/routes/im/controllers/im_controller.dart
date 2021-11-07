import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/im_conversations_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/services/im_service.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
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
  String? get id => EMClient().currentUsername;

  /// 环信 版本
  String? get version => EMClient().sdkVersion;

  /// 环信是否登录
  bool get isConnected => _connected.value;
  final _connected = EMClient().connected.obs;

  /// 环信是否登录
  bool get isSignIn =>
      _isSignIn.value &&
      EMClient().currentUsername != null &&
      imAuth.userId! == EMClient().currentUsername;
  final _isSignIn = EMClient().isLoginBefore.obs;

  /// 错误代码
  int get errorCode => _errorCode.value;
  final _errorCode = 0.obs;

  /// 会话列表
  List<IMConversationEntity> get conversations => _conversations.toList();
  final _conversations = <IMConversationEntity>[].obs;

  /// 初始化
  Future<bool> init() async {
    try {
      await getIMAuthService();
      await getSelfIMInfoService();
      // 配置环信
      const options = EMOptions(appKey: AppConfig.easeMobAppKey);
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
      await EMClient().init(options);
      // 连接监听
      EMClient().addConnectionListener(this);
      // 收消息监听
      EMClient().chatManager.addListener(this);
      refreshConversations();
      return true;
    } catch (error, stackTrace) {
      Logger().debug(
        'init',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init().then((value) => signInEaseMod());
  }

  /// 关闭
  void close() {
    EMClient().removeConnectionListener(this);
    EMClient().chatManager.removeListener(this);
  }

  /// 初始化
  @override
  void onClose() {
    super.onClose();
    close();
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
    refreshConversations();
  }

  /// 收到消息已送达
  @override
  void onMessagesDelivered(List<EMMessage> messages) {
    Logger().info('onMessagesDelivered');
    refreshConversations();
  }

  /// 收到消息被撤回
  @override
  void onMessagesRecalled(List<EMMessage> messages) {
    Logger().info('onMessagesRecalled');
    refreshConversations();
  }

  /// 会话列表变化
  @override
  void onConversationsUpdate() {
    Logger().info('onConversationsUpdate');
    refreshConversations();
  }

  /// 会话已读`from`是已读的发送方, `to`是已读的接收方
  @override
  void onConversationRead(String? from, String? to) {
    Logger().info('onConversationRead');
    refreshConversations();
  }

  /// 登录环信
  Future<bool> signInEaseMod() async {
    if (!accountAvailable) {
      close();
      await init();
    }
    // TODO 不可以强制退出，只在需要退出的时候退出
    if (!accountAvailable) {
      await signOutEaseMod();
      return false;
    }
    if (!isSignIn) {
      try {
        await EMClient().login(imAuth.userId!, imAuth.password!);
        _isSignIn(EMClient().currentUsername != null);
        _connected(EMClient().connected);
        return isSignIn;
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
    _errorCode(0);
    _conversations.assignAll([]);
    clearIMAuthAndInfo();
    try {
      final _result = await EMClient().logout();
      refreshConversations();
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'signOutEaseMod',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取会话详情缓存键
  String getConversationInfoCacheKey(String id) {
    return 'IM_CONVERSATION_INFO_OF_$id';
  }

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
    if (!isSignIn) {
      final _result = await signInEaseMod();
      if (!_result) {
        return _getConversationsResult(pageIndex);
      }
    }
    if (pageIndex == 1) {
      try {
        // 获取环信会话列表
        // getConversationsFromServer
        final _allConversations =
            await EMClient().chatManager.loadAllConversations();
        final _nextConversations = <IMConversationEntity>[];
        // TODO 批量获取群组详情
        for (final _item in _allConversations) {
          if (_item.id != null && _item.id != '') {
            String? _name;
            String? _avatar;
            if (_item.type == EMConversationType.GroupChat) {
              final _group = await _item.getGroupInfo();
              _name = _group?.name;
            } else {
              final _user = await _item.getUserInfo();
              _name = _user?.nickName;
              _avatar = _user?.avatarUrl;
            }
            _nextConversations.add(
              IMConversationEntity(
                id: _item.id,
                type: EMConversation.typeToInt(_item.type),
                emcType: _item.type,
                conversation: _item,
                name: _name,
                avatar: _avatar,
              ),
            );
          }
        }
        // 更新
        _conversations.assignAll(_nextConversations);
      } on EMError catch (error, stackTrace) {
        Logger().debug(
          'getConversations',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return _getConversationsResult(pageIndex);
  }

  /// 刷新会话列表
  Future<void> refreshConversations() async {
    conversationListController.silentRefresh();
  }
}
