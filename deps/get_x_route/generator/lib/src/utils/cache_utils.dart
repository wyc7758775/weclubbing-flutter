import 'dart:convert';

import 'package:get_x_route_generator/src/models/config_model.dart';

///
abstract class CacheUtils {
  ///
  static String encode(List<GetXRouteConfigModel> allConf) {
    return jsonEncode(allConf);
  }

  ///
  static List<GetXRouteConfigModel> decode(String content) {
    final List<dynamic> json = jsonDecode(content) as List<dynamic>;
    final allConf = <GetXRouteConfigModel>[];
    for (final conf in json) {
      allConf.add(GetXRouteConfigModel.fromJson(conf as Map<String, dynamic>));
    }
    return allConf;
  }
}
