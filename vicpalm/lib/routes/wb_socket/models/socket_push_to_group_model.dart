import 'package:com_weclubbing_vicpalm/routes/wb_socket/models/socket_push_base_model.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/types.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/util.dart';

/// groupId : 100
/// _ct : 183684583
/// type : 3
/// text : "{\"ok\":true}"
/// recvUid : "999990"

/// 客户端发送信息给某个组
/// 默认有回执
class WBSocketPushToGroupModel extends WBSocketPushBaseModel {
  /// 构造
  WBSocketPushToGroupModel({
    required this.groupId,
    WBSocketPushType? type,
    String? text,
    int? cid,
    int? ct,
  })  : assert(type == WBSocketPushType.setGroup ||
            type == WBSocketPushType.toGroupNeedResponse ||
            type == WBSocketPushType.toGroupNoneResponse),
        super(
          type: type ?? WBSocketPushType.toGroupNeedResponse,
          text: text,
          cid: cid,
          ct: ct,
        );

  ///
  WBSocketPushToGroupModel.fromJson(Map<String, dynamic> json) {
    groupId = tryParseString(json['groupId']);
    final _base = WBSocketPushBaseModel.fromJson(json);
    type = _base.type;
    text = _base.text;
    textData = _base.textData;
    cid = _base.cid;
    ct = _base.ct;
    sid = _base.sid;
    st = _base.st;
    srcUid = _base.srcUid;
  }

  /// 无响应
  WBSocketPushToGroupModel.needResponse({
    required this.groupId,
    String? text,
  }) : super(
          type: WBSocketPushType.toGroupNeedResponse,
          text: text,
        );

  /// 无响应
  WBSocketPushToGroupModel.noneResponse({
    required this.groupId,
    String? text,
  }) : super(
          type: WBSocketPushType.toGroupNoneResponse,
          text: text,
        );

  ///
  String? groupId;

  ///
  @override
  Map<String, dynamic> toReply() {
    final map = super.toReply();
    map['groupId'] = groupId;
    return map;
  }

  ///
  @override
  Map<String, dynamic> toJson() {
    final map = super.toJson();
    map['groupId'] = groupId;
    return map;
  }
}
