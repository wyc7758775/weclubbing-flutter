import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/location_manager.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart';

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

  /// 关键字
  final keyWord = "".obs;

  /// 页码
  int page = 1;

  /// 关键词索引
  final tabIndex = 0.obs;

  /// 当前城市
  final city = "".obs;

  /// 经纬度
  double? lat, lng;

  /// 关键词列表
  final titles = ["广场", "美食", "KTV", "商城", "商场", "电影院", "酒吧", "公园", "快餐"];

  /// 地图数据
  final mapDataList = <Map>[].obs;

  @override
  void initState() {
    super.initState();

    if (LocationManager().locationInfo["city"] == null) {
      LocationManager().getLocation(
          isOnce: true,
          success: (loc) {
            if (loc["city"] != null) {
              initData(loc);
            } else {
              getData();
            }
          });
    } else {
      initData(LocationManager().locationInfo);
    }
  }

  void initData(Map<String, Object> loc) {
    if (loc["city"] != null) {
      lat = loc["lat"] as double;
      lng = loc["lng"] as double;
      refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "地址选择",
        backgroundColor: DSColors.white,
        body: Column(
          children: [
            getSearch(),
            getMap(context),
            getTabBar(),
            getRecord(context),
          ],
        ));
  }

  /// 地图创建回调
  void onMapCreated(AMapController controller) {
    _mapController = controller;
    _mapController!
        .moveCamera(CameraUpdate.newLatLng(LatLng(lat ?? 0, lng ?? 0)));
  }

  /// 刷新
  Future<bool> refresh() async {
    await getData();
    return true;
  }

  /// 获取数据
  Future<void> getData({bool refresh = false, String? key}) async {
    if (refresh) {
      page = 1;
    }
    if (key != null) {
      controller.getProjectMapAround(
          key: key, city: city.value, backList: mapDataList);
    } else if (keyWordController.text.isNotEmpty) {
      controller.getProjectMapAround(
          key: keyWordController.text, city: city.value, backList: mapDataList);
    } else {
      controller.getProjectMapAround(
          lat: lat,
          city: city.value,
          lng: lng,
          key: titles[tabIndex.value],
          backList: mapDataList);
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
            child: Container(
              width: 70,
              margin: const EdgeInsets.only(right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "南宁",
                    style: TextStyle(
                      color: DSColors.black,
                      fontSize: 14,
                    ),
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
                keyWord(value);
                Future.delayed(const Duration(milliseconds: 1000), () {
                  if (value == keyWordController.text) {
                    getData();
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
      set.add(Marker(position: LatLng(lat ?? 0, lng ?? 0)));
      return SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height / 4,
        child: AMapWidget(
          apiKey: AppConfig.aMapKey,
          onMapCreated: onMapCreated,
          markers: set,
        ),
      );
    });
  }

  /// 关键词
  Widget getTabBar() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: DSColors.black9)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: titles.asMap().keys.map((index) {
            return DSTouchable(
              onPress: () {
                tabIndex(index);
                getData();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  titles[index],
                  style: TextStyle(
                      fontSize: 12,
                      color: index == tabIndex.value
                          ? DSColors.primaryColor
                          : DSColors.red),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  /// 记录
  Widget getRecord(BuildContext context) {
    return Expanded(
        child: MediaQuery.removePadding(
            context: context,
            child: EasyRefresh(
              onRefresh: refresh,
              onLoad: getData,
              child: ListView.builder(
                itemCount: mapDataList.length,
                itemBuilder: (BuildContext context, int index) {
                  final item = mapDataList[index];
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
                        children: [
                          Text(
                            item["name"].toString(),
                            style:
                                TextStyle(color: DSColors.black, fontSize: 14),
                          ),
                          Text(
                            item["address"].toString(),
                            style:
                                TextStyle(color: DSColors.black9, fontSize: 12),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            )));
  }
}
