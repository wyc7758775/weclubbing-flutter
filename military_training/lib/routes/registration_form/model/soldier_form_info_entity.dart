import 'package:military_training/generated/json/base/json_convert_content.dart';
import 'package:military_training/generated/json/base/json_field.dart';

class SoldierFormInfoEntity with JsonConvert<SoldierFormInfoEntity> {
  String? headImage;
  String? name;
  String? phone;
  int? gender;
  String? birthday;
  String? nation;
  String? native;
  String? education;
  String? political;
  String? armsType;
  String? enlistmentTime;
  String? dischargeTime;
  int? married;
  String? idCode;
  String? originalTroops;
  String? address;
  String? instructorLevel;
  String? militaryRank;
  String? workUnit;
  int? fullTime;
  String? idFront;
  String? idBack;
  List<String>? evidence;
}
