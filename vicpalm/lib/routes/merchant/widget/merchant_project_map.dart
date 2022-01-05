import 'dart:math';

import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/pages/merchant_details.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 企业详情-房地产项目周边
// ignore: must_be_immutable
class MerchantProjectMap extends StatelessWidget {
  ///
  MerchantProjectMap({
    Key? key,
    // required this.estateList,
    required this.helper,
  }) : super(key: key);

  /// 企业工具类
  final MerchantDetailsHelper helper;

  /// 企业详情数据控制器
  final controller = Get.find<CompanyController>();

  /// 地图控制器
  AMapController? _mapController;

  /// 经纬度
  double lat = 0, lng = 0;

  /// tab索引
  final tabIndex = 0.obs;

  /// 显示

  /// 地图创建回调
  void onMapCreated(AMapController controller) {
    _mapController = controller;
    _mapController!
        .moveCamera(CameraUpdate.newLatLngZoom(LatLng(lat, lng), 18));
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final estate = helper.estate.value;
      lat = double.parse(estate.orderRealEstateAttach?.lat ?? "0");
      lng = double.parse(estate.orderRealEstateAttach?.lng ?? "0");

      if (_mapController != null) {
        _mapController!.moveCamera(CameraUpdate.newLatLng(LatLng(lat, lng)));
        _mapController!.takeSnapshot().then((value) {});
      }

      if (helper.mapDataList.isEmpty) {
        return Container();
      }

      return Container(
        margin: const EdgeInsets.only(left: 12, right: 12),
        padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(8)),
          color: DSColors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "项目周边",
              style: TextStyle(
                fontSize: 17,
                color: DSColors.black3,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                height: 132,
                child: AMapWidget(
                  apiKey: AppConfig.aMapKey,
                  onMapCreated: onMapCreated,
                  markers: <Marker>{Marker(position: LatLng(lat, lng))},
                ),
              ),
            ),
            const SizedBox(height: 18),
            Column(
              children: [
                SizedBox(
                  height: 31,
                  // padding: EdgeInsets.only(left: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Obx(() {
                          List<Widget> list =
                              helper.mapDataList.asMap().keys.map((index) {
                            final item = helper.mapDataList[index];
                            return DSTouchable(
                                onPress: () {
                                  tabIndex(index);
                                },
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        ImageIcon(
                                          AssetImage(item["icon"].toString()),
                                          size: 16,
                                          color: index == tabIndex.value
                                              ? DSColors.primaryColor
                                              : DSColors.black9,
                                        ),
                                        const SizedBox(
                                          width: 2,
                                        ),
                                        Text(
                                          item["title"].toString(),
                                          style: TextStyle(
                                              color: index == tabIndex.value
                                                  ? DSColors.primaryColor
                                                  : DSColors.black9,
                                              fontSize: 15),
                                        )
                                      ],
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(top: 4),
                                      height: 2,
                                      width: 16,
                                      color: index == tabIndex.value
                                          ? DSColors.primaryColor
                                          : null,
                                    )
                                  ],
                                ));
                          }).toList();

                          /*
                          for (int i = list.length; i >= 0; i--) {
                            if (list.length > 4) {
                              list.removeLast();
                            }
                          }*/

                          if (helper.mapDataList.length > 4) {
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Wrap(spacing: 32, children: list),
                            );
                          } else {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: list,
                            );
                          }
                        }),
                      ),
                    ],
                  ),
                ),
                Obx(() {
                  final map = helper.mapDataList[tabIndex.value];
                  final temp = map["data"] as RxList<AmapPoisPois>;
                  final list = <AmapPoisPois>[];
                  for (int i = 0; i < (min(temp.length, 3)); i++) {
                    list.add(temp[i]);
                  }
                  return Column(
                    children: list.asMap().keys.map((i) {
                      final item = list[i];
                      if (i > 3) {
                        return Container();
                      }
                      return Container(
                        decoration: BoxDecoration(
                            border: i == 3
                                ? null
                                : Border(
                                    bottom: BorderSide(
                                        width: 0.5,
                                        color: DSColors.borderColor))),
                        padding: const EdgeInsets.only(top: 12, bottom: 12),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.name ?? "",
                                    style: TextStyle(
                                        fontSize: 15, color: DSColors.black3),
                                  ),
                                ),
                                SizedBox(
                                  width: 80,
                                  child: Text(
                                    "${item.distance ?? 0}m",
                                    style: TextStyle(
                                        fontSize: 13, color: DSColors.black9),
                                    textAlign: TextAlign.end,
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: map["title"].toString() == "交通"
                                      ? Wrap(
                                          spacing: 4,
                                          runSpacing: 4,
                                          children: item.address
                                              .toString()
                                              .split(";")
                                              .map((temp) {
                                            return Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 2,
                                                      horizontal: 6),
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                    color:
                                                        DSColors.primaryColor),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Text(
                                                "$temp路",
                                                style: TextStyle(
                                                    color:
                                                        DSColors.primaryColor,
                                                    fontSize: 11),
                                              ),
                                            );
                                          }).toList(),
                                        )
                                      : Text(
                                          item.address ?? "",
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: DSColors.black9),
                                        ),
                                ),
                                // const SizedBox(width: 80)
                              ],
                            )
                          ],
                        ),
                      );
                    }).toList(),
                  );
                })

                /*
                Expanded(
                    child: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  removeBottom: true,
                  child: Obx(() {
                    final map = helper.mapDataList[tabIndex.value];
                    final list = map["data"] as RxList<AmapPoisPois>;

                    return ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: list.length,
                      itemBuilder: (BuildContext context, int index) {
                      },
                    );
                  }),
                )),
                */
              ],
            ),
            const SizedBox(
              height: 16,
            ),
            DSTouchable(
                onPress: () {
                  Get.toNamed<dynamic>(
                      RealEstatePageKeys.realEstateHouseDetails);
                },
                child: Container(
                  height: 42,
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius: BorderRadius.circular(21),
                  ),
                  child: Center(
                    child: Text(
                      "查看项目",
                      style: TextStyle(color: DSColors.white, fontSize: 15),
                    ),
                  ),
                )),
            const SizedBox(height: 12),
          ],
        ),
      );
    });
  }
}
