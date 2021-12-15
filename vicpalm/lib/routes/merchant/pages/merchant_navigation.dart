import 'dart:io';
import 'dart:ui';

import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/map_util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';

import 'package:amap_flutter_base/amap_flutter_base.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';

@GetXRouteGetPage(name: CompanyPageKeys.merchantNavigation)

/// 企业导航
class MerchantNavigation extends StatefulWidget {
  ///
  const MerchantNavigation({Key? key}) : super(key: key);

  @override
  _MerchantNavigationState createState() => _MerchantNavigationState();
}

class _MerchantNavigationState extends State<MerchantNavigation> {
  AMapController? _mapController;

  /// 企业名儿
  String? name = Get.parameters["name"];

  /// 企业经纬度
  double? lat = double.parse(Get.parameters["lat"] == null
          ? "0"
          : Get.parameters["lat"].toString()),
      lng = double.parse(Get.parameters["lng"] == null
          ? "0"
          : Get.parameters["lng"].toString());

  /// 企业地址
  String? address = Get.parameters["address"];

  void onMapCreated(AMapController controller) {
    setState(() {
      _mapController = controller;

      _mapController!
          .moveCamera(CameraUpdate.newLatLng(LatLng(lat ?? 0, lng ?? 0)));
    });
  }

  @override
  Widget build(BuildContext context) {
    final set = <Marker>{};
    set.add(Marker(position: LatLng(lat ?? 0, lng ?? 0)));

    return PageWidget(
      titleLabel: name,
      isTouchHideInput: false,
      action: [
        DSTouchable(
            onPress: toNavigation,
            child: Row(
              children: [
                Icon(
                  Icons.gps_fixed,
                  color: DSColors.primaryColor,
                  size: 20,
                ),
                const SizedBox(
                  width: 4,
                ),
                Text(
                  "导航",
                  style: TextStyle(color: DSColors.primaryColor, fontSize: 12),
                ),
              ],
            ))
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: AMapWidget(
              apiKey: AppConfig.aMapKey,
              onMapCreated: onMapCreated,
              privacyStatement: const AMapPrivacyStatement(
                  hasAgree: true, hasContains: true, hasShow: true),
              markers: set,
            ),
          ),
          Container(
            // height: 50 + MediaQueryData.fromWindow(window).padding.bottom,
            padding: EdgeInsets.only(
                top: 12,
                bottom: MediaQueryData.fromWindow(window).padding.bottom == 0
                    ? 24
                    : MediaQueryData.fromWindow(window).padding.bottom + 12,
                left: 16,
                right: 16),
            color: DSColors.white,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    address ?? "",
                    style: TextStyle(color: DSColors.black3, fontSize: 15),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  void toNavigation() async {
    List<Map<String, String>> title = [];
    bool isInstall = await MapUtil.isAmapMapInstall();
    if (isInstall) {
      title.add({"title": "高德地图", "tag": "amap"});
    }
    isInstall = await MapUtil.isBaiduMapInstall();
    if (isInstall) {
      title.add({"title": "百度地图", "tag": "baidu"});
    }
    isInstall = await MapUtil.isTencentMapInstall();
    if (isInstall) {
      title.add({"title": "腾讯地图", "tag": "qq"});
    }
    if (Platform.isIOS) {
      title.add({"title": "谷歌地图", "tag": "google"});
    }

    if (title.isEmpty) {
      DSToast.show(
        text: "未检测到第三方地图",
      );
    } else {
      Get.bottomSheet<dynamic>(SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(color: DSColors.white),
          padding: EdgeInsets.only(
              bottom: MediaQueryData.fromWindow(window).padding.bottom == 0
                  ? 12
                  : MediaQueryData.fromWindow(window).padding.bottom),
          child: Wrap(
            children: <Widget>[
              for (var map in title)
                DSTouchable(
                  onPress: () {
                    if (map["tag"] == "amap") {
                      MapUtil.gotoAMap(longitude: lat ?? 0, latitude: lng ?? 0);
                    } else if (map["tag"] == "baidu") {
                      MapUtil.gotoBaiduMap(
                          longitude: lat ?? 0, latitude: lng ?? 0);
                    } else if (map["tag"] == "qq") {
                      MapUtil.gotoTencentMap(
                          longitude: lat ?? 0, latitude: lng ?? 0);
                    } else if (map["tag"] == "google") {
                      MapUtil.gotoGoogleMap(
                          longitude: lat ?? 0, latitude: lng ?? 0);
                    }
                    Get.back<dynamic>();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    height: 45,
                    decoration: BoxDecoration(
                        border: Border(
                            bottom: BorderSide(color: DSColors.color_F8))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          map["title"].toString(),
                          style: TextStyle(color: DSColors.black),
                        )
                      ],
                    ),
                  ),
                ),
              DSTouchable(
                onPress: () {
                  Get.back<dynamic>();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  height: 45,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "取消",
                        style: TextStyle(color: DSColors.black),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ));
    }
  }
}
