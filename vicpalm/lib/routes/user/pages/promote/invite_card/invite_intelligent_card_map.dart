import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart' as base;
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:flutter/material.dart';

class InviteIntelligentCardMap extends StatefulWidget {
  const InviteIntelligentCardMap({Key? key}) : super(key: key);

  @override
  _InviteIntelligentCardMapState createState() =>
      _InviteIntelligentCardMapState();
}

class _InviteIntelligentCardMapState extends State<InviteIntelligentCardMap> {
  /// 经纬度
  final lat = 0.0.obs, lng = 0.0.obs;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final set = <Marker>{};
      if (lat.value > 0 && lng.value > 0) {
        set.add(
          Marker(
            position: base.LatLng(lat.value, lng.value),
          ),
        );
      }
      return SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height / 8,
        child: AMapWidget(
          apiKey: AppConfig.aMapKey,
          privacyStatement: const base.AMapPrivacyStatement(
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
