import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///已购买的增值服务信息
class PayServiceInfoEntity with JsonConvert<PayServiceInfoEntity> {
  int? timeST;
  int? timeCheck;
  double? timeUsed;
  String? serviceCode;
  String? accountType;
  String? serviceName;
  double? timeRest;
  String? timeET;
  double? timeSum;
  String? id;
  String? account;
  int? status;
  String? timeUnit;
}
