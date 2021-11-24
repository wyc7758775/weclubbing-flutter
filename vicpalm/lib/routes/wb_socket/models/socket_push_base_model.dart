import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/util.dart';

int _cid = 0;

/// 客户端推送信息类型
enum WBSocketPushType {
  /// 给用户，3
  toUser,

  /// 给群组，无响应，1
  toGroupNoneResponse,

  /// 给群组，有响应，4
  toGroupNeedResponse,
}

/// type : 3
/// text : "{\"ok\":true}"

/// 客户端推送信息
class WBSocketPushBaseModel {
  /// 构造
  WBSocketPushBaseModel({
    this.type,
    this.text,
    int? cid,
    int? ct,
  })  : cid = cid ?? (_cid += 1),
        ct = DateTime.now().millisecondsSinceEpoch;

  ///
  WBSocketPushBaseModel.fromJson(Map<String, dynamic> json) {
    type = intToType(tryParseInt(json['type']) ?? tryParseInt(json['typemsg']));
    text = tryParseString(json['text']);
    cid = tryParseInt(json['_cid']);
    ct = tryParseInt(json['_ct']);
  }

  /// 类型
  WBSocketPushType? type;

  /// json字符串
  String? text;

  /// cid为由客戶端生成的号
  int? cid;

  /// ct为客戶端生成的时间戳
  int? ct;

  /// 类型值
  int get typeValue => typeToInt(type);

  ///
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['type'] = typeValue;
    map['typemsg'] = typeValue;
    map['text'] = text;
    map['_cid'] = cid;
    map['_ct'] = ct;
    return map;
  }

  ///
  WBSocketPushType intToType(int? value) {
    switch (value) {
      case 4:
        return WBSocketPushType.toGroupNeedResponse;
      case 1:
        return WBSocketPushType.toGroupNoneResponse;
      default:
        return WBSocketPushType.toUser;
    }
  }

  ///
  int typeToInt(WBSocketPushType? value) {
    switch (value) {
      case WBSocketPushType.toGroupNeedResponse:
        return 4;
      case WBSocketPushType.toGroupNoneResponse:
        return 1;
      default:
        return 3;
    }
  }
}
