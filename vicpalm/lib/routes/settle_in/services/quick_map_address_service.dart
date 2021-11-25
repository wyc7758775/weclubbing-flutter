import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';

////
mixin QuickMapAddressService {
  /// 获取地图周边信息
  /// msh 2021/10/20 10:23
  ///
  /// 参数：
  ///
  /// * [lat，lng] 类型: [double], 必填 经纬度
  /// * [key] 类型: [String], 必填 搜索关键字
  /// * [radius] 类型: [int], 必填 搜索范围单位米
  /// 结果：
  ///
  /// * [EstateList] - 如果为null则返回空的实体
  ///
  Future<List<AmapPoisPois>> getProjectMapAroundService({
    double? lat,
    double? lng,
    String? city,
    required String key,
    int? radius,
    String? type,
    int? limit,
    int? page,
  }) async {
    try {
      String url = "";

      final data = <String, String>{
        'key': AppConfig.aMapWebKey,
        "keywords": key,
        "types": type ?? "",
        "offset": (limit ?? 5).toString(),
        "page": (page ?? 1).toString(),
      };

      if (radius != null) {
        data["radius"] = radius.toString();
      }

      if (lat != null && lng != null && lat > 0 && lng > 0) {
        data['location'] = "$lng,$lat";
        url = "https://restapi.amap.com/v3/place/around";
      } else {
        url = "https://restapi.amap.com/v5/place/text?parameters";
      }

      if (city != null) {
        data['city'] = city;
      }

      final _result = await ApiClient().get<Map<String, dynamic>>(
        url,
        queryParameters: data,
      );
      if (_result.data != null) {
        final aMapPois = AmapPoisEntity().fromJson(_result.data!);
        return aMapPois.pois ?? [];
      }
    } catch (e) {
      Logger().debug("getEstateList", error: e);
    }
    return [];
  }
}
