import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GetCardSignatureListResponseEntity
    with JsonConvert<GetCardSignatureListResponseEntity> {
  late bool result;
  late String resultCode;
  late String message;
  late List<GetCardSignatureListResponseData> data;
}

class GetCardSignatureListResponseData
    with JsonConvert<GetCardSignatureListResponseData> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late String clerkId;
  late String title;
  late String content;
  late String url;
}
