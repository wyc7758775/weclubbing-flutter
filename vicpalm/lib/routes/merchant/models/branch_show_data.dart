import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///  智控店企业展示数据
class BranchShowData with JsonConvert<BranchShowData> {
  dynamic? id;
  String? type;
  String? code;
  dynamic? name;

  ///  jsonStr
  String? value;
  String? merchantCode;
  dynamic? merchantName;
  dynamic? merchantShortName;

  ///  jsonStr
  String? valueOrder;

  ///  jsonStr
  String? valueShow;
}
