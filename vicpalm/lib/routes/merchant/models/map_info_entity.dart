import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class MapInfo with JsonConvert<MapInfo> {
  String? type;
  List<MapInfoFeatures>? features;
}

class MapInfoFeatures with JsonConvert<MapInfoFeatures> {
  String? type;
  MapInfoFeaturesProperties? properties;
  MapInfoFeaturesGeometry? geometry;
}

class MapInfoFeaturesProperties with JsonConvert<MapInfoFeaturesProperties> {
  int? adcode;
  String? name;
  List<double>? center;
  List<double>? centroid;
  int? childrenNum;
  String? level;
  MapInfoFeaturesPropertiesParent? parent;
  int? subFeatureIndex;
  List<int>? acroutes;
}

class MapInfoFeaturesPropertiesParent
    with JsonConvert<MapInfoFeaturesPropertiesParent> {
  int? adcode;
}

class MapInfoFeaturesGeometry with JsonConvert<MapInfoFeaturesGeometry> {
  String? type;
  List<dynamic>? coordinates;
}
