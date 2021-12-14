import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';

amapPoisEntityFromJson(AmapPoisEntity data, Map<String, dynamic> json) {
  if (json['status'] != null) {
    data.status = json['status'].toString();
  }
  if (json['info'] != null) {
    data.info = json['info'].toString();
  }
  if (json['infocode'] != null) {
    data.infocode = json['infocode'].toString();
  }
  if (json['pois'] != null) {
    data.pois =
        (json['pois'] as List).map((v) => AmapPoisPois().fromJson(v)).toList();
  }
  return data;
}

Map<String, dynamic> amapPoisEntityToJson(AmapPoisEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['status'] = entity.status;
  data['info'] = entity.info;
  data['infocode'] = entity.infocode;
  data['pois'] = entity.pois?.map((v) => v.toJson())?.toList();
  return data;
}

amapPoisPoisFromJson(AmapPoisPois data, Map<String, dynamic> json) {
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['location'] != null) {
    data.location = json['location'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['typecode'] != null) {
    data.typecode = json['typecode'].toString();
  }
  if (json['pname'] != null) {
    data.pname = json['pname'].toString();
  }
  if (json['cityname'] != null) {
    data.cityname = json['cityname'].toString();
  }
  if (json['adname'] != null) {
    data.adname = json['adname'].toString();
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['pcode'] != null) {
    data.pcode = json['pcode'].toString();
  }
  if (json['citycode'] != null) {
    data.citycode = json['citycode'].toString();
  }
  if (json['adcode'] != null) {
    data.adcode = json['adcode'].toString();
  }
  if (json['distance'] != null) {
    data.distance = json['distance'] is String
        ? int.tryParse(json['distance'])
        : json['distance'].toInt();
  }
  return data;
}

Map<String, dynamic> amapPoisPoisToJson(AmapPoisPois entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['name'] = entity.name;
  data['id'] = entity.id;
  data['location'] = entity.location;
  data['type'] = entity.type;
  data['typecode'] = entity.typecode;
  data['pname'] = entity.pname;
  data['cityname'] = entity.cityname;
  data['adname'] = entity.adname;
  data['address'] = entity.address;
  data['pcode'] = entity.pcode;
  data['citycode'] = entity.citycode;
  data['adcode'] = entity.adcode;
  data['distance'] = entity.distance;
  return data;
}
