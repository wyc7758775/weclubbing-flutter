import 'package:amap_flutter_base/amap_flutter_base.dart';
import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/location_manager.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';

/// 选地址
@GetXRouteGetPage(name: AddressPageKeys.locationPicker, binding: CompanyBinding)
class LocationPicker extends StatefulWidget {
  ///
  const LocationPicker({Key? key}) : super(key: key);

  @override
  _LocationPickerState createState() => _LocationPickerState();
}

class _LocationPickerState extends State<LocationPicker> {
  /// 搜索关键字
  final keyWordController = TextEditingController();

  /// 地图控制器
  AMapController? _mapController;

  ///
  final controller = Get.find<CompanyController>();

  /// 定位管理器
  final locationManager = LocationManager();

  /// 页码
  int page = 1;

  /// 关键词索引
  final tabIndex = 99.obs;

  /// 当前城市
  final city = "".obs;

  /// 经纬度
  final lat = 0.0.obs, lng = 0.0.obs;

  /// 当前城市code
  String adCode = "";

  /// 是否移动地图
  bool isMove = false;

  /// 关键词列表
  final titles = ["广场", "美食", "KTV", "商城", "商场", "电影院", "酒吧", "公园", "快餐"];

  /// 地图数据
  final mapDataList = <AmapPoisPois>[].obs;

  /// 列表控制器
  final listController = DSListController<AmapPoisPois>();

  /// 定位列表控制器
  final locationListController = DSListController<dynamic>();

  /// 展示列表
  final showKeyList = false.obs;

  @override
  void initState() {
    super.initState();

    /// 跑完这里，要么有经纬度，要么有adCode
    locationManager.checkPermission().then((value) {
      if (value) {
        if (LocationManager.locationInfo["city"] == null) {
          locationManager.getLocation(
              isOnce: true,
              success: (loc) {
                if (loc["city"] != null) {
                  city(loc["city"].toString());
                  adCode = loc["cityCode"].toString();
                  initData(loc);
                } else {
                  initDefaultData();
                }
              });
        } else {
          city(LocationManager.locationInfo["city"].toString());
          initData(LocationManager.locationInfo);
        }
      } else {
        initDefaultData();
      }
    });
  }

  void initDefaultData() {
    final user = Get.find<UserController>().userInfo;
    if ((user.cityName ?? "").isNotEmpty &&
        user.cityId != null &&
        (user.lat ?? 0) > 0 &&
        (user.lng ?? 0) > 0) {
      lng(user.lng!);
      lat(user.lat!);
      city(Get.find<UserController>().userInfo.cityName ?? "");
      adCode = Get.find<UserController>().userInfo.cityId.toString();
      listController.callRefresh();
    } else {
      city("南宁");
      adCode = "450000";
      lng(108.1911);
      lat(22.4912);
      listController.callRefresh();
    }
    if (_mapController != null) {
      _mapController!
          .moveCamera(CameraUpdate.newLatLng(LatLng(lat.value, lng.value)));
    }
  }

  void initData(Map<String, Object> loc) {
    if (loc["city"] != null) {
      final latitude =
          loc["latitude"] != null ? loc["latitude"] as double : 0.0;
      final longitude =
          loc["longitude"] != null ? loc["longitude"] as double : 0.0;
      lat(latitude);
      lng(longitude);
      listController.callRefresh();

      _mapController?.moveCamera(
          CameraUpdate.newLatLngZoom(LatLng(lat.value, lng.value), 18));
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        isTouchHideInput: false,
        titleLabel: "地址选择",
        backgroundColor: DSColors.white,
        body: Column(
          children: [
            getSearch(),
            getMap(context),
            getTabBar(),
            Expanded(
              child: Obx(() {
                if (city.isNotEmpty || (lat > 0 && lng > 0)) {
                  return getRecord(context);
                } else {
                  return Container();
                }
              }),
            ),
          ],
        ));
  }

  /// 地图创建回调
  void onMapCreated(AMapController controller) {
    _mapController = controller;
    if (lat.value > 0 && lng.value > 0) {
      isMove = true;
      _mapController!.moveCamera(
          CameraUpdate.newLatLngZoom(LatLng(lat.value, lng.value), 18));
    }
  }

  /// 移动地图停止
  void _onCameraMoveEnd(CameraPosition? cameraPosition) {
    if (null == cameraPosition) {
      return;
    }
    if (!isMove) {
      lat(cameraPosition.target.latitude);
      lng(cameraPosition.target.longitude);
      // refresh();
      locationListController.callRefresh();
      keyWordController.text = "";
      showKeyList(false);
    } else {
      isMove = false;
    }
  }

  /// 移动地图
  void _onCameraMove(CameraPosition? cameraPosition) {
    if (null == cameraPosition) {
      return;
    }
  }

  /// 搜索条
  Widget getSearch() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(AddressPageKeys.cityChoosePage)!
                  .then((dynamic value) {
                if (value != null) {
                  city(value["name"].toString());
                  adCode = value["cityCode"].toString();
                  lat(value["lat"] as double);
                  lng(value["lng"] as double);

                  _mapController?.moveCamera(CameraUpdate.newLatLngZoom(
                      LatLng(lat.value, lng.value), 18));

                  showKeyList(false);
                  locationListController.callRefresh();
                }
              });
            },
            child: Container(
              width: 70,
              margin: const EdgeInsets.only(right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Obx(() {
                      return Text(
                        city.value,
                        style: TextStyle(
                          color: DSColors.black,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      );
                    }),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down_outlined,
                    size: 20,
                    color: DSColors.black9,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: TextField(
              controller: keyWordController,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "搜索地址...",
                hintStyle: TextStyle(color: DSColors.black9, fontSize: 14),
              ),
              onChanged: (value) {
                Future.delayed(const Duration(milliseconds: 1000), () {
                  if (value == keyWordController.text) {
                    // refresh();
                    listController.callRefresh();
                  }
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 地图
  Widget getMap(BuildContext context) {
    return Obx(() {
      final set = <Marker>{};
      if (lat.value > 0 && lng.value > 0) {
        set.add(Marker(position: LatLng(lat.value, lng.value)));
      }
      return SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height / 4,
        child: AMapWidget(
          privacyStatement: const AMapPrivacyStatement(
              hasAgree: true, hasContains: true, hasShow: true),
          apiKey: AppConfig.aMapKey,
          onMapCreated: onMapCreated,
          onCameraMoveEnd: _onCameraMoveEnd,
          onCameraMove: _onCameraMove,
          markers: set,
          myLocationStyleOptions: MyLocationStyleOptions(true),
        ),
      );
    });
  }

  /// 关键词
  Widget getTabBar() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: DSColors.color_F8)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Obx(() {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: titles.asMap().keys.map((index) {
                return DSTouchable(
                  onPress: () {
                    tabIndex(index);
                    showKeyList(true);
                    listController.callRefresh();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: tabIndex.value == index
                          ? DSColors.red
                          : DSColors.white,
                    ),
                    child: Text(
                      titles[index],
                      style: TextStyle(
                          fontSize: 12,
                          color: index == tabIndex.value
                              ? DSColors.white
                              : DSColors.red),
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        }),
      ),
    );
  }

  /// 记录
  Widget getRecord(BuildContext context) {
    return Obx(() {
      return MediaQuery.removePadding(
        context: context,
        child: !showKeyList.value ? getLocationRecord() : getSearchRecord(),
      );
    });
  }

  /// 没有关键字或者点击tab，按照逆地理编码查询当前定位附近数据
  Widget getLocationRecord() {
    return DSList<dynamic>.list(
      listController: locationListController,
      requestNetworkData: (int pageIndex) async {
        final result =
            await controller.getGeocodeData(lat: lat.value, lng: lng.value);

        final temp = result["regeocode"] as Map;

        final roadinters = temp["addressComponent"] as Map;

        final adCode = roadinters["adcode"].toString();

        final pois = temp["pois"] as List;

        for (final map in pois) {
          map["adCode"] = adCode;
          map["cityName"] = roadinters["city"].toString();
          map["pname"] = roadinters["province"].toString();
          map["adName"] = roadinters["district"].toString();
        }

        return DSListRequestNetworkResult<dynamic>(
          data: pois,
        );
      },
      itemBuilder: (dynamic item, int index) {
        if (item["address"] is! String) {
          return Container();
        }
        return DSTouchable(
          onPress: () {
            final res = AmapPoisPois()
              ..name = item["name"].toString()
              ..adcode = item["adCode"].toString()
              ..id = item["id"].toString()
              ..address = item["address"].toString()
              ..location = item["location"].toString()
              ..cityname = item["cityName"].toString()
              ..pname = item["pname"].toString()
              ..adname = item["adName"].toString();
            Get.back(result: res);
          },
          child: Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: DSColors.color_F8),
              ),
              color: DSColors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      (item["name"] ?? "").toString(),
                      style: TextStyle(color: DSColors.black, fontSize: 14),
                    ),
                  ],
                ),
                Text(
                  (item["address"] ?? "").toString(),
                  style: TextStyle(color: DSColors.black9, fontSize: 12),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget getSearchRecord() {
    return DSList<AmapPoisPois>.list(
      listController: listController,
      requestNetworkData: (int pageIndex) async {
        if (pageIndex == 1) {
          mapDataList.clear();
        }
        List<AmapPoisPois> result;
        String key = keyWordController.text.isNotEmpty
            ? keyWordController.text
            : tabIndex.value != 99
                ? titles[tabIndex.value]
                : "";
        result = await controller.getProjectMapAround(
            page: pageIndex, key: key, city: city.value);
        mapDataList.addAll(result);

        return DSListRequestNetworkResult<AmapPoisPois>(
          data: result,
        );
      },
      itemBuilder: (AmapPoisPois item, int index) {
        /*
          if (index == 0 && _mapController != null) {
            final temp = item.location.toString().split(",");
            Future.delayed(const Duration(milliseconds: 300), () {
              lat(double.parse(temp[1]));
              lng(double.parse(temp[0]));
              isMove = true;
              _mapController!.moveCamera(
                  CameraUpdate.newLatLngZoom(LatLng(lat.value, lng.value), 14));
            });
          }

           */
        if (item.address is! String) {
          return Container();
        }
        return DSTouchable(
          onPress: () {
            Get.back(result: item);
          },
          child: Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: DSColors.color_F8),
              ),
              color: DSColors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      item.name ?? "",
                      style: TextStyle(color: DSColors.black, fontSize: 14),
                    ),
                  ],
                ),
                Text(
                  item.address ?? "",
                  style: TextStyle(color: DSColors.black9, fontSize: 12),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
