import 'package:amap_flutter_base/amap_flutter_base.dart';
import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:flutter/material.dart';

/// create by 韦斌 on 2021/11/15 14:50
/// 说明: 编辑临时名片
class EditTemporaryCardMap extends StatefulWidget {
  /// 编辑临时名片
  const EditTemporaryCardMap({Key? key}) : super(key: key);

  @override
  State<EditTemporaryCardMap> createState() => _EditTemporaryCardMapState();
}

class _EditTemporaryCardMapState extends State<EditTemporaryCardMap> {
  /// 经纬度
  final lat = 0.0.obs, lng = 0.0.obs;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final set = <Marker>{};
      if (lat.value > 0 && lng.value > 0) {
        set.add(
          Marker(
            position: LatLng(
              lat.value,
              lng.value,
            ),
          ),
        );
      }
      return SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height / 8,
        child: AMapWidget(
          apiKey: AppConfig.aMapKey,
          privacyStatement: const AMapPrivacyStatement(
              hasAgree: true, hasContains: true, hasShow: true),
          // onMapCreated: onMapCreated,
          // onCameraMoveEnd: _onCameraMoveEnd,
          // onCameraMove: _onCameraMove,
          markers: set,
        ),
      );
    });
  }
}
