import 'package:im_flutter_sdk/im_flutter_sdk.dart';

import 'get_im_chat_list_response_entity.dart';

/// 会话列表项
class IMConversationEntity {
  /// 构造
  const IMConversationEntity({
    this.id,
    this.type,
    this.emcType,
    this.conversation,
    this.name,
    this.avatar,
  });

  /// id
  final String? id;

  /// 类型
  final int? type;

  /// 环信类型
  final EMConversationType? emcType;

  /// 会话
  final EMConversation? conversation;

  /// 名称
  final String? name;

  /// 图标
  final String? avatar;

  /// 拷贝
  IMConversationEntity copyWith({
    String? id,
    int? type,
    EMConversationType? emcType,
    EMConversation? conversation,
    GetImChatListResponseData? info,
    String? name,
    String? avatar,
  }) =>
      IMConversationEntity(
        id: id ?? this.id,
        type: type ?? this.type,
        emcType: emcType ?? this.emcType,
        conversation: conversation ?? this.conversation,
        name: name ?? this.name,
        avatar: avatar ?? this.avatar,
      );

  /// 序列化
  factory IMConversationEntity.fromJson(Map<String, dynamic>? json) {
    IMConversationEntity _result = const IMConversationEntity();
    if (json != null) {
      if (json['id'] != null) {
        _result = _result.copyWith(id: json['id'] as String?);
      }
      if (json['type'] != null) {
        _result = _result.copyWith(type: json['type'] as int?);
        _result = _result.copyWith(
            emcType: EMConversation.typeFromInt(
          (json['type'] as int?) ?? 0,
        ));
      }
      if (json['emcType'] != null) {
        _result =
            _result.copyWith(emcType: json['emcType'] as EMConversationType?);
      }
      if (json['conversation'] != null) {
        _result = _result.copyWith(
          conversation: EMConversation.fromJson(
            json['conversation'] as Map<String, dynamic>?,
          ),
        );
      }
      if (json['name'] != null) {
        _result = _result.copyWith(name: json['name'] as String?);
      }
      if (json['avatar'] != null) {
        _result = _result.copyWith(avatar: json['avatar'] as String?);
      }
    }
    return _result;
  }

  /// 序列化
  Map<String, dynamic> toJson() {
    final _result = <String, dynamic>{};
    _result['id'] = id;
    _result['type'] = type;
    if (conversation != null) {
      _result['conversation'] = conversation!.toJson();
    }
    _result['name'] = name;
    _result['avatar'] = avatar;
    return _result;
  }
}
