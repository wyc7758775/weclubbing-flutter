import 'package:com_weclubbing_vicpalm/routes/check_in/models/check_in_fee_list_entity.dart';

checkInFeeListEntityFromJson(
    CheckInFeeListEntity data, Map<String, dynamic> json) {
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'].toString();
  }
  if (json['roleName'] != null) {
    data.roleName = json['roleName'].toString();
  }
  if (json['text'] != null) {
    data.text = json['text'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['img'] != null) {
    data.img = json['img'].toString();
  }
  if (json['imgBtn'] != null) {
    data.imgBtn = json['imgBtn'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['protocol'] != null) {
    data.protocol = json['protocol'].toString();
  }
  if (json['online'] != null) {
    data.online = json['online'] is String
        ? int.tryParse(json['online'])
        : json['online'].toInt();
  }
  if (json['offline'] != null) {
    data.offline = json['offline'] is String
        ? int.tryParse(json['offline'])
        : json['offline'].toInt();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['feeRaw'] != null) {
    data.feeRaw = json['feeRaw'] is String
        ? int.tryParse(json['feeRaw'])
        : json['feeRaw'].toInt();
  }
  if (json['merchant'] != null) {
    data.merchant = json['merchant'] is String
        ? int.tryParse(json['merchant'])
        : json['merchant'].toInt();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  return data;
}

Map<String, dynamic> checkInFeeListEntityToJson(CheckInFeeListEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['type'] = entity.type;
  data['fee'] = entity.fee;
  data['typeName'] = entity.typeName;
  data['roleName'] = entity.roleName;
  data['text'] = entity.text;
  data['name'] = entity.name;
  data['img'] = entity.img;
  data['imgBtn'] = entity.imgBtn;
  data['url'] = entity.url;
  data['protocol'] = entity.protocol;
  data['online'] = entity.online;
  data['offline'] = entity.offline;
  data['merchantType'] = entity.merchantType;
  data['feeRaw'] = entity.feeRaw;
  data['merchant'] = entity.merchant;
  data['ultimate'] = entity.ultimate;
  data['channel'] = entity.channel;
  return data;
}
