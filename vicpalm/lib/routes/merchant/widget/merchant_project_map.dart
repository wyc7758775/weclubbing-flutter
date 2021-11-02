import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/pages/merchant_details.dart';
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

  /// 项目列表
  // final List<EstateListList> estateList;

  /// 企业工具类
  final MerchantDetailsHelper helper;

  /// 企业详情数据控制器
  final controller = Get.find<CompanyController>();

  /// 数据表
  // final dataList = <Map>[].obs;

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
    _mapController!.moveCamera(CameraUpdate.newLatLng(LatLng(lat, lng)));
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
        margin: const EdgeInsets.only(top: 34, left: 16, right: 16),
        padding: const EdgeInsets.only(left: 12, right: 12, top: 12, bottom: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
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
            const SizedBox(height: 8),
            SizedBox(
              height: 245,
              child: Column(
                children: [
                  SizedBox(
                    height: 42,
                    child: Obx(() {
                      int count = helper.mapDataList.length > 4
                          ? 4
                          : helper.mapDataList.length;

                      double width =
                          (MediaQuery.of(context).size.width - 32) / count;

                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children:
                              helper.mapDataList.asMap().keys.map((index) {
                            final item = helper.mapDataList[index];
                            return DSTouchable(
                                onPress: () {
                                  tabIndex(index);
                                },
                                child: SizedBox(
                                  width: width,
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            ImageIcon(
                                              AssetImage(
                                                  item["icon"].toString()),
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
                                                  fontSize: 14),
                                            )
                                          ],
                                        ),
                                      ),
                                      Container(
                                        height: 2,
                                        width: 16,
                                        color: index == tabIndex.value
                                            ? DSColors.primaryColor
                                            : null,
                                      )
                                    ],
                                  ),
                                ));
                          }).toList(),
                        ),
                      );
                    }),
                  ),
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
                          final item = list[index];
                          return Container(
                            decoration: BoxDecoration(
                                border: Border(
                                    bottom:
                                        BorderSide(color: DSColors.color_E5))),
                            constraints: const BoxConstraints(minHeight: 65),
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
                                            fontSize: 14,
                                            color: DSColors.black),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 80,
                                      child: Text(
                                        "${item.distance ?? 0}m",
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: DSColors.black9),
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
                                              spacing: 6,
                                              runSpacing: 3,
                                              children: item.address
                                                  .toString()
                                                  .split(";")
                                                  .map((temp) {
                                                return Container(
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                      vertical: 2,
                                                      horizontal: 3),
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: DSColors
                                                            .primaryColor),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                  ),
                                                  child: Text(
                                                    "$temp路",
                                                    style: TextStyle(
                                                        color: DSColors
                                                            .primaryColor,
                                                        fontSize: 10),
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
                                    const SizedBox(width: 80)
                                  ],
                                )
                              ],
                            ),
                          );
                        },
                      );
                    }),
                  )),
                ],
              ),
            )
          ],
        ),
      );
    });
  }
}
