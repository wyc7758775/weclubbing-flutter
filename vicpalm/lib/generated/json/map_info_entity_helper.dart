import 'package:com_weclubbing_vicpalm/routes/merchant/models/map_info_entity.dart';

mapInfoFromJson(MapInfo data, Map<String, dynamic> json) {
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['features'] != null) {
    data.features = (json['features'] as List)
        .map((v) => MapInfoFeatures().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> mapInfoToJson(MapInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['type'] = entity.type;
  data['features'] = entity.features?.map((v) => v.toJson())?.toList();
  return data;
}

mapInfoFeaturesFromJson(MapInfoFeatures data, Map<String, dynamic> json) {
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['properties'] != null) {
    data.properties = MapInfoFeaturesProperties().fromJson(json['properties']);
  }
  if (json['geometry'] != null) {
    data.geometry = MapInfoFeaturesGeometry().fromJson(json['geometry']);
  }
  return data;
}

Map<String, dynamic> mapInfoFeaturesToJson(MapInfoFeatures entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['type'] = entity.type;
  data['properties'] = entity.properties?.toJson();
  data['geometry'] = entity.geometry?.toJson();
  return data;
}

mapInfoFeaturesPropertiesFromJson(
    MapInfoFeaturesProperties data, Map<String, dynamic> json) {
  if (json['adcode'] != null) {
    data.adcode = json['adcode'] is String
        ? int.tryParse(json['adcode'])
        : json['adcode'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['center'] != null) {
    data.center = (json['center'] as List)
        .map((v) => v is String ? double.tryParse(v) : v.toDouble())
        .toList()
        .cast<double>();
  }
  if (json['centroid'] != null) {
    data.centroid = (json['centroid'] as List)
        .map((v) => v is String ? double.tryParse(v) : v.toDouble())
        .toList()
        .cast<double>();
  }
  if (json['childrenNum'] != null) {
    data.childrenNum = json['childrenNum'] is String
        ? int.tryParse(json['childrenNum'])
        : json['childrenNum'].toInt();
  }
  if (json['level'] != null) {
    data.level = json['level'].toString();
  }
  if (json['parent'] != null) {
    data.parent = MapInfoFeaturesPropertiesParent().fromJson(json['parent']);
  }
  if (json['subFeatureIndex'] != null) {
    data.subFeatureIndex = json['subFeatureIndex'] is String
        ? int.tryParse(json['subFeatureIndex'])
        : json['subFeatureIndex'].toInt();
  }
  if (json['acroutes'] != null) {
    data.acroutes = (json['acroutes'] as List)
        .map((v) => v is String ? int.tryParse(v) : v.toInt())
        .toList()
        .cast<int>();
  }
  return data;
}

Map<String, dynamic> mapInfoFeaturesPropertiesToJson(
    MapInfoFeaturesProperties entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['adcode'] = entity.adcode;
  data['name'] = entity.name;
  data['center'] = entity.center;
  data['centroid'] = entity.centroid;
  data['childrenNum'] = entity.childrenNum;
  data['level'] = entity.level;
  data['parent'] = entity.parent?.toJson();
  data['subFeatureIndex'] = entity.subFeatureIndex;
  data['acroutes'] = entity.acroutes;
  return data;
}

mapInfoFeaturesPropertiesParentFromJson(
    MapInfoFeaturesPropertiesParent data, Map<String, dynamic> json) {
  if (json['adcode'] != null) {
    data.adcode = json['adcode'] is String
        ? int.tryParse(json['adcode'])
        : json['adcode'].toInt();
  }
  return data;
}

Map<String, dynamic> mapInfoFeaturesPropertiesParentToJson(
    MapInfoFeaturesPropertiesParent entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['adcode'] = entity.adcode;
  return data;
}

mapInfoFeaturesGeometryFromJson(
    MapInfoFeaturesGeometry data, Map<String, dynamic> json) {
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['coordinates'] != null) {
    data.coordinates =
        (json['coordinates'] as List).map((v) => v).toList().cast<dynamic>();
  }
  return data;
}

Map<String, dynamic> mapInfoFeaturesGeometryToJson(
    MapInfoFeaturesGeometry entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['type'] = entity.type;
  data['coordinates'] = entity.coordinates;
  return data;
}
