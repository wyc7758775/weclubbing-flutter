import 'package:military_training/routes/registration_form/model/soldier_form_info_entity.dart';

soldierFormInfoEntityFromJson(
    SoldierFormInfoEntity data, Map<String, dynamic> json) {
  if (json['headImage'] != null) {
    data.headImage = json['headImage'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['gender'] != null) {
    data.gender = json['gender'] is String
        ? int.tryParse(json['gender'])
        : json['gender'].toInt();
  }
  if (json['birthday'] != null) {
    data.birthday = json['birthday'].toString();
  }
  if (json['nation'] != null) {
    data.nation = json['nation'].toString();
  }
  if (json['native'] != null) {
    data.native = json['native'].toString();
  }
  if (json['education'] != null) {
    data.education = json['education'].toString();
  }
  if (json['political'] != null) {
    data.political = json['political'].toString();
  }
  if (json['armsType'] != null) {
    data.armsType = json['armsType'].toString();
  }
  if (json['enlistmentTime'] != null) {
    data.enlistmentTime = json['enlistmentTime'].toString();
  }
  if (json['dischargeTime'] != null) {
    data.dischargeTime = json['dischargeTime'].toString();
  }
  if (json['married'] != null) {
    data.married = json['married'] is String
        ? int.tryParse(json['married'])
        : json['married'].toInt();
  }
  if (json['idCode'] != null) {
    data.idCode = json['idCode'].toString();
  }
  if (json['originalTroops'] != null) {
    data.originalTroops = json['originalTroops'].toString();
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['instructorLevel'] != null) {
    data.instructorLevel = json['instructorLevel'].toString();
  }
  if (json['militaryRank'] != null) {
    data.militaryRank = json['militaryRank'].toString();
  }
  if (json['workUnit'] != null) {
    data.workUnit = json['workUnit'].toString();
  }
  if (json['fullTime'] != null) {
    data.fullTime = json['fullTime'] is String
        ? int.tryParse(json['fullTime'])
        : json['fullTime'].toInt();
  }
  if (json['idFront'] != null) {
    data.idFront = json['idFront'].toString();
  }
  if (json['idBack'] != null) {
    data.idBack = json['idBack'].toString();
  }
  if (json['evidence'] != null) {
    data.evidence = (json['evidence'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  return data;
}

Map<String, dynamic> soldierFormInfoEntityToJson(SoldierFormInfoEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['headImage'] = entity.headImage;
  data['name'] = entity.name;
  data['phone'] = entity.phone;
  data['gender'] = entity.gender;
  data['birthday'] = entity.birthday;
  data['nation'] = entity.nation;
  data['native'] = entity.native;
  data['education'] = entity.education;
  data['political'] = entity.political;
  data['armsType'] = entity.armsType;
  data['enlistmentTime'] = entity.enlistmentTime;
  data['dischargeTime'] = entity.dischargeTime;
  data['married'] = entity.married;
  data['idCode'] = entity.idCode;
  data['originalTroops'] = entity.originalTroops;
  data['address'] = entity.address;
  data['instructorLevel'] = entity.instructorLevel;
  data['militaryRank'] = entity.militaryRank;
  data['workUnit'] = entity.workUnit;
  data['fullTime'] = entity.fullTime;
  data['idFront'] = entity.idFront;
  data['idBack'] = entity.idBack;
  data['evidence'] = entity.evidence;
  return data;
}
