import 'package:com_weclubbing_vicpalm/routes/merchant/models/branch_show_data.dart';

branchShowDataFromJson(BranchShowData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'];
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'];
  }
  if (json['value'] != null) {
    data.value = json['value'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'];
  }
  if (json['merchantShortName'] != null) {
    data.merchantShortName = json['merchantShortName'];
  }
  if (json['valueOrder'] != null) {
    data.valueOrder = json['valueOrder'].toString();
  }
  if (json['valueShow'] != null) {
    data.valueShow = json['valueShow'].toString();
  }
  return data;
}

Map<String, dynamic> branchShowDataToJson(BranchShowData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['type'] = entity.type;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['value'] = entity.value;
  data['merchantCode'] = entity.merchantCode;
  data['merchantName'] = entity.merchantName;
  data['merchantShortName'] = entity.merchantShortName;
  data['valueOrder'] = entity.valueOrder;
  data['valueShow'] = entity.valueShow;
  return data;
}
