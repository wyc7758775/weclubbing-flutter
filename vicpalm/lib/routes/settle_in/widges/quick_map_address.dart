import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/location_manager.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/quick_map_address_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart';

/// 快速选择地址
class QuickMapAddress extends StatefulWidget {
  ///
  const QuickMapAddress({
    Key? key,
    this.lat,
    this.lng,
    this.address,
    this.provinceCode,
    this.provinceName,
    this.cityCode,
    this.cityName,
    this.areaCode,
    this.areaName,
    this.titleName = "定位地址",
    this.paddingEdge = 16,
    this.borderRadius = 12,
    this.warnText = "",
    this.examineStatus = false,
  }) : super(key: key);

  ///经度
  final double? lat;

  ///纬度
  final double? lng;

  ///详细地址
  final String? address;

  ///省
  final String? provinceCode;

  ///省
  final String? provinceName;

  ///城市
  final String? cityCode;

  ///城市
  final String? cityName;

  ///区域
  final String? areaCode;

  ///区域
  final String? areaName;

  ///区域
  final double? paddingEdge;

  ///圆角
  final double? borderRadius;

  ///
  final String? titleName;

  ///审核提示
  final String? warnText;

  ///是审核中
  final bool? examineStatus;

  @override
  _QuickMapAddressState createState() => _QuickMapAddressState();
}

class _QuickMapAddressState extends State<QuickMapAddress> {
  final _quickMapController = Get.put(QuickMapAddressController());

  final _textController = TextEditingController();

  /// 定位管理器
  final locationManager = LocationManager();

  ///
  AMapController? mapController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fastLocation();
  }

  @override
  Widget build(BuildContext context) {
    ///如果不传就用默认的
    return Container(
      padding: EdgeInsets.all(widget.paddingEdge ?? 0),
      decoration: BoxDecoration(
          color: context.color_ffffff,
          borderRadius: BorderRadius.all(
            Radius.circular(widget.borderRadius ?? 0),
          )),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  DSImage.asset("assets/images/settlein/checkinLocation.png",
                      width: 20, height: 20),
                  SizedBox(width: context.wbSize.s12),
                ],
              ),
              SizedBox(
                  width: 200,
                  child: Row(
                    children: [
                      Text(
                        "${widget.titleName}",
                        style: context.t16.normal,
                      ),
                      if (widget.warnText != "")
                        DSTouchable(
                          onPress: () {
                            DSDialog.show(
                                titleText: "拒绝理由",
                                cancelText: null,
                                messageText: widget.warnText,
                                onConfirm: () {
                                  /// 直接调起支付
                                });
                          },
                          child: Row(
                            children: [
                              const SizedBox(height: 40, width: 8),
                              DSImage.asset(
                                "assets/images/settlein/icon_circle_question.png",
                                width: 14,
                                height: 14,
                              ),
                              const SizedBox(width: 6),
                              Text("查看拒绝理由",
                                  style: context.t11.color_red(context))
                            ],
                          ),
                        ),
                      if (widget.examineStatus == true)
                        Text("审核中", style: context.t11.color_red(context))
                    ],
                  )),
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          Row(
            children: [
              SizedBox(
                height: 40,
                width: context.wbSize.s12 + 20,
              ),
              Expanded(
                  child: DSTouchable(
                onPress: () {
                  locationPicker();
                },
                child: Row(
                  children: [
                    Text('所在地区:', style: context.t16.normal),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 180,
                      child: Obx(
                        () => Text(
                          _quickMapController.provinceName == ""
                              ? '请选择所在地区'
                              : "${_quickMapController.provinceName}"
                                  "${_quickMapController.cityName}"
                                  "${_quickMapController.areaName}",
                          style: _quickMapController.provinceName == ""
                              ? context.t14.light
                              : context.t14.normal,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                    DSTouchable(
                      onPress: () {
                        locationPicker();
                      },
                      child: DSImage.asset(
                        'assets/images/icon_location@3x.png',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  ],
                ),
              )),
            ],
          ),
          Row(
            children: [
              SizedBox(
                width: context.wbSize.s12 + 20,
              ),
              Row(
                children: [
                  Text(
                    "详细地址:",
                    style: context.t16.normal,
                  ),
                  const SizedBox(width: 12),
                  Obx(() {
                    _textController.text = _quickMapController.address;
                    return SizedBox(
                      width: 200,
                      child: TextField(
                        controller: _textController,
                        maxLines: 1,
                        maxLength: 20,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          hintText: "详细地址",
                          counterText: '',
                          hintStyle: context.t14.light,
                        ),
                        style: context.t14.normal,
                        onChanged: (val) {
                          _quickMapController.address = val;
                        },
                      ),
                    );
                  })
                ],
              )
            ],
          ),
          Row(
            children: [
              SizedBox(
                width: context.wbSize.s12 + 20,
              ),
              getMap(context),
            ],
          )
        ],
      ),
    );
  }

  /// 地图
  Widget getMap(BuildContext context) {
    return Obx(() {
      final set = <Marker>{};
      if (_quickMapController.lat > 0 && _quickMapController.lng > 0) {
        set.add(Marker(
            position:
                LatLng(_quickMapController.lat, _quickMapController.lng)));
      }
      return SizedBox(
        width: MediaQuery.of(context).size.width -
            context.wbSize.s12 -
            20 -
            36 -
            16,
        height: MediaQuery.of(context).size.height / 4,
        child: AMapWidget(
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

  /// 地图创建回调
  void onMapCreated(AMapController controller) {
    mapController = controller;
    if (_quickMapController.lat > 0 && _quickMapController.lng > 0) {
      _quickMapController.isMove = true;
      mapController!.moveCamera(CameraUpdate.newLatLngZoom(
          LatLng(_quickMapController.lat, _quickMapController.lng), 14));
    }
  }

  /// 移动地图停止
  void _onCameraMoveEnd(CameraPosition? cameraPosition) {
    if (null == cameraPosition) {
      return;
    }
  }

  /// 移动地图
  void _onCameraMove(CameraPosition? cameraPosition) {
    if (null == cameraPosition) {
      return;
    }
  }

  /// 选则地址
  void locationPicker() {
    Get.toNamed<dynamic>(AddressPageKeys.locationPicker)!
        .then((dynamic value) async {
      moveLocation(value as AmapPoisPois);
    });
  }

  ///快速定位
  void fastLocation() {
    ///数据不全就去快速定位一次
    locationManager.checkPermission().then((value) {
      if (value) {
        locationManager.getLocation(
            isOnce: true,
            success: (loc) {
              final location = AmapPoisPois();
              location.cityname = loc["city"].toString();
              location.citycode = loc["cityCode"].toString();
              location.address = loc["address"].toString();
              location.adcode = loc["adCode"].toString();
              location.pname = loc["province"].toString();
              location.adname = loc["district"].toString();
              String lat1 = loc["latitude"].toString();
              String lng1 = loc["longitude"].toString();
              location.location = lng1 + "," + lat1;
              location.pcode = loc["adCode"].toString();

              if ((_quickMapController.lat == 0 &&
                      _quickMapController.lng == 0) ||
                  _quickMapController.address == "") {
                // //
                _quickMapController.provinceName = loc["province"].toString();
                _quickMapController.cityName = loc["city"].toString();
                _quickMapController.cityCode = loc["cityCode"].toString();
                _quickMapController.areaName = loc["district"].toString();
                _quickMapController.address = loc["address"].toString();
                _quickMapController.lat = double.parse(lat1);
                _quickMapController.lng = double.parse(lng1);
              } else {
                _quickMapController.provinceName = loc["province"].toString();
                _quickMapController.cityName = loc["city"].toString();
                _quickMapController.cityCode = loc["cityCode"].toString();
                _quickMapController.areaName = loc["district"].toString();
              }

              if (location.location != "") {
                Future.delayed(const Duration(milliseconds: 2000), () {
                  ///移动地图
                  if (mapController != null) {
                    mapController!.moveCamera(CameraUpdate.newLatLngZoom(
                        LatLng(
                            _quickMapController.lat, _quickMapController.lng),
                        16));
                  }
                });
              }
            });
      }
    });
  }

  ///选好地址后定位地图
  void moveLocation(AmapPoisPois value) {
    String location = value.location ?? "";
    if (location != "") {
      List<String> arr = location.split(',');
      if (arr.isNotEmpty && arr.length > 1) {
        double lng1 = double.parse(arr[0]);
        double lat1 = double.parse(arr[1]);

        if (value.cityname != null &&
            value.cityname != "" &&
            value.cityname!.isNotEmpty &&
            value.cityname != "[]") {
          _quickMapController.cityName = value.cityname ?? "";
        } else {
          _quickMapController.cityName = "";
        }
        if (value.pname != null &&
            value.pname != "" &&
            value.pname!.isNotEmpty) {
          _quickMapController.provinceName = value.pname ?? "";
        } else {
          _quickMapController.provinceName = "";
        }
        if (value.adname != null &&
            value.adname != "" &&
            value.adname!.isNotEmpty) {
          _quickMapController.areaName = value.adname ?? "";
        } else {
          _quickMapController.areaName = "";
        }
        if (value.address != null &&
            value.address != "" &&
            value.address!.isNotEmpty) {
          final address = value.address ?? "";
          _quickMapController.address = _quickMapController.provinceName +
              _quickMapController.cityName +
              _quickMapController.areaName +
              address;
        }
        _quickMapController.lat = lat1;
        _quickMapController.lng = lng1;
        Future.delayed(const Duration(milliseconds: 2000), () {
          ///移动地图
          if (mapController != null) {
            mapController!
                .moveCamera(CameraUpdate.newLatLngZoom(LatLng(lat1, lng1), 16));
          }
        });
      }
    }
  }
}
