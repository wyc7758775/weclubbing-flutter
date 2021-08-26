import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 未到账金额
class UnArrivalInfo with JsonConvert<UnArrivalInfo> {
  late double createdTime;
  late double settledTime;
  late String userId;
  late double amount;
  late String memo;
  late String type;
  late String relationCode;
  late String productUrl;
  late String summary;
}
