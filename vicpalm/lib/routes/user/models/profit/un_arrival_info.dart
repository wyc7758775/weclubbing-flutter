import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 未到账金额
class UnArrivalInfo with JsonConvert<UnArrivalInfo> {
  double? createdTime;
  double? settledTime;
  String? userId;
  double? amount;
  String? memo;
  String? type;
  String? relationCode;
  String? productUrl;
  String? summary;
}
