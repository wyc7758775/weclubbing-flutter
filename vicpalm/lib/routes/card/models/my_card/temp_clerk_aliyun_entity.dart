import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class TempClerkAliyunEntity with JsonConvert<TempClerkAliyunEntity> {
  List<TempClerkAliyunCardsinfo>? cardsinfo;
  TempClerkAliyunMessage? message;
}

class TempClerkAliyunCardsinfo with JsonConvert<TempClerkAliyunCardsinfo> {
  String? type;
  List<TempClerkAliyunCardsinfoItems>? items;
}

class TempClerkAliyunCardsinfoItems
    with JsonConvert<TempClerkAliyunCardsinfoItems> {
  String? nID;
  String? index;
  String? content;
  String? desc;
}

class TempClerkAliyunMessage with JsonConvert<TempClerkAliyunMessage> {
  String? value;
  int? status;
}
