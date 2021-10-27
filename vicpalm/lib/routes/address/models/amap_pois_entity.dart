import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class AmapPoisEntity with JsonConvert<AmapPoisEntity> {
  String? status;
  String? info;
  String? infocode;
  List<AmapPoisPois>? pois;
}

class AmapPoisPois with JsonConvert<AmapPoisPois> {
  String? name;
  String? id;
  String? location;
  String? type;
  String? typecode;
  String? pname;
  String? cityname;
  String? adname;
  String? address;
  String? pcode;
  String? citycode;
  String? adcode;
  int? distance;
}
