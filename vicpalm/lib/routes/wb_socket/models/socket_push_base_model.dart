import 'dart:convert';

import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/types.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/util.dart';

int _cid = 0;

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
  WBSocketPushBaseModel.fromJson(Map<String, dynamic> value) {
    type =
        intToType(tryParseInt(value['type']) ?? tryParseInt(value['typemsg']));
    text = tryParseString(value['text']);
    try {
      if (text != null) {
        final dynamic _textData = json.decode(text!);
        if (_textData is Map) {
          textData = _textData.cast<String, dynamic>();
        }
      }
    } catch (_) {}
    cid = tryParseInt(value['_cid']);
    ct = tryParseInt(value['_ct']);
    sid = tryParseInt(value['_sid']);
    st = tryParseInt(value['_st']);
    srcUid = tryParseInt(value['srcUid']);
  }

  /// 类型
  WBSocketPushType? type;

  /// json字符串
  String? text;

  /// json字符串
  Map<String, dynamic>? textData;

  /// cid为由客戶端生成的号
  int? cid;

  /// ct为客戶端生成的时间戳
  int? ct;

  /// sid为由服务端生成的号
  int? sid;

  /// st为服务端生成的时间戳
  int? st;

  ///
  int? srcUid;

  /// 类型值
  int get typeValue => typeToInt(type);

  ///
  Map<String, dynamic> toReply() {
    final map = <String, dynamic>{};
    final _type = typeToInt(WBSocketPushType.reply);
    map['type'] = _type;
    map['typemsg'] = _type;
    map['_sid'] = sid;
    map['_st'] = st;
    return map;
  }

  ///
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['type'] = typeValue;
    map['typemsg'] = typeValue;
    if (text != null) {
      map['text'] = text;
    }
    if (cid != null) {
      map['_cid'] = cid;
    }
    if (ct != null) {
      map['_ct'] = ct;
    }
    return map;
  }

  ///
  WBSocketPushType intToType(int? value) {
    switch (value) {
      case 16:
        return WBSocketPushType.reply;
      case 4:
        return WBSocketPushType.toGroupNeedResponse;
      case 2:
        return WBSocketPushType.setGroup;
      case 1:
        return WBSocketPushType.toGroupNoneResponse;
      default:
        return WBSocketPushType.toUser;
    }
  }

  ///
  int typeToInt(WBSocketPushType? value) {
    switch (value) {
      case WBSocketPushType.reply:
        return 16;
      case WBSocketPushType.toGroupNeedResponse:
        return 4;
      case WBSocketPushType.setGroup:
        return 2;
      case WBSocketPushType.toGroupNoneResponse:
        return 1;
      default:
        return 3;
    }
  }
}
