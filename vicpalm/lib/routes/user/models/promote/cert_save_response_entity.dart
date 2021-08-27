import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class CertSaveResponseEntity with JsonConvert<CertSaveResponseEntity> {
  bool? result;
  String? resultCode;
  String? message;
  CertSaveResponseData? data;
}

class CertSaveResponseData with JsonConvert<CertSaveResponseData> {
  int? count;
}
