import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class MerchantChartEntity with JsonConvert<MerchantChartEntity> {
  int? id;
  String? type;
  String? code;
  String? name;
  String? value;
  String? merchantCode;
  String? merchantName;
  String? merchantShortName;
  String? valueOrder;
  String? valueShow;
}
