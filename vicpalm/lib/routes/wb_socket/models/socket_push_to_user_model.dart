import 'package:com_weclubbing_vicpalm/routes/wb_socket/models/socket_push_base_model.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/types.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/util.dart';

/// _cid : 100
/// _ct : 183684583
/// type : 3
/// text : "{\"ok\":true}"
/// recvUid : "999990"

/// 客户端发送信息给某个用戶
/// _cid为由客戶端生成的号
/// _ct为客戶端生成的时间戳
/// 服务器收到_cid的值后会原样给客戶端返回_cid的值
/// 协议号为非1的附加_cid都会有返回值
class WBSocketPushToUserModel extends WBSocketPushBaseModel {
  /// 构造
  WBSocketPushToUserModel({
    required this.recvUid,
    String? text,
    int? cid,
    int? ct,
  }) : super(
          type: WBSocketPushType.toUser,
          text: text,
          cid: cid,
          ct: ct,
        );

  ///
  WBSocketPushToUserModel.fromJson(Map<String, dynamic> json) {
    recvUid = tryParseString(json['recvUid'] as String?);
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

  ///
  String? recvUid;

  ///
  @override
  Map<String, dynamic> toReply() {
    final map = super.toReply();
    map['recvUid'] = recvUid;
    return map;
  }

  ///
  @override
  Map<String, dynamic> toJson() {
    final map = super.toJson();
    map['recvUid'] = recvUid;
    return map;
  }
}
