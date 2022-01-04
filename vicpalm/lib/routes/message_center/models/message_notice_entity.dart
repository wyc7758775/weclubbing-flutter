import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///消息设置
class MessageNoticeEntity with JsonConvert<MessageNoticeEntity> {
  dynamic createdTime;
  dynamic modifiedTime;
  double? status;
  dynamic userId;
  String? type;
  String? typeName;
}
