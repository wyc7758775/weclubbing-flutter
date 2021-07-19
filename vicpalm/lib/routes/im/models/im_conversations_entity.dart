import 'package:im_flutter_sdk/im_flutter_sdk.dart';

import 'get_im_chat_list_response_entity.dart';

/// 会话列表项
class IMConversationEntity {
  /// 构造
  IMConversationEntity({
    required this.id,
    required this.type,
    required this.emcType,
    required this.conversation,
    required this.info,
  });

  /// id
  String id;

  /// 类型
  int type;

  /// 环信类型
  EMConversationType emcType;

  /// 会话
  EMConversation conversation;

  /// 详情
  GetImChatListResponseData info;
}
