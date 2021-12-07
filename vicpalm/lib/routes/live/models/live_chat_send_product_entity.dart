import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 直播收发商品消息模型
class LiveChatSendProductEntity with JsonConvert<LiveChatSendProductEntity> {
  ///
  int? id;

  ///
  String? code;

  ///
  String? title;

  ///
  String? imgUrl;

  ///
  int? maxPrice;

  ///
  int? minPrice;

  ///
  int? total;

  ///
  int? totalNum;
}
