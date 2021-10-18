import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///  商家购买的服务列表
class ServiceList with JsonConvert<ServiceList> {
  String? id;
  double? status;
  String? accountType;
  String? account;
  String? serviceCode;
  String? serviceName;
  double? timeST;
  double? timeET;
  double? timeCheck;
  String? timeUnit;
  double? timeSum;
  double? timeUsed;
  double? timeRest;
}
